/**
 * BizPilot AI - AI 服务
 * 
 * 处理与 AI 助手的通信
 */

import 'dart:convert';
import 'package:http/http.dart' as http;

/// AI 消息模型
class AIMessage {
  final String role;
  final String content;
  final DateTime? timestamp;

  AIMessage({
    required this.role,
    required this.content,
    this.timestamp,
  });

  Map<String, dynamic> toJson() => {
    'role': role,
    'content': content,
  };

  factory AIMessage.fromJson(Map<String, dynamic> json) => AIMessage(
    role: json['role'] as String,
    content: json['content'] as String,
    timestamp: json['timestamp'] != null 
      ? DateTime.parse(json['timestamp'] as String) 
      : null,
  );
}

/// AI 回复结果
class AIResponse {
  final String reply;
  final String model;
  final int tokens;

  AIResponse({
    required this.reply,
    required this.model,
    required this.tokens,
  });

  factory AIResponse.fromJson(Map<String, dynamic> json) => AIResponse(
    reply: json['reply'] as String,
    model: json['model'] as String? ?? 'unknown',
    tokens: json['usage']?['total_tokens'] as int? ?? 0,
  );
}

/// AI 服务类
class AIService {
  // Supabase Edge Function URL（需要替换为实际部署的URL）
  static const String _baseUrl = 'https://your-project.supabase.co/functions/v1/ai-chat';
  
  // OpenAI API Key（通过 Supabase Edge Function 传递）
  String? _apiKey;

  AIService({String? apiKey}) : _apiKey = apiKey;

  /// 设置 API Key
  void setApiKey(String apiKey) {
    _apiKey = apiKey;
  }

  /// 发送消息并获取回复
  Future<AIResponse> sendMessage(List<AIMessage> messages) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${_apiKey ?? ''}',
        },
        body: jsonEncode({
          'messages': messages.map((m) => m.toJson()).toList(),
          'api_key': _apiKey,
          'model': 'gpt-4',
          'temperature': 0.7,
          'max_tokens': 2000,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return AIResponse.fromJson(data);
      } else {
        final error = jsonDecode(response.body);
        throw AIException(
          error['error'] ?? 'AI服务调用失败',
          response.statusCode,
        );
      }
    } catch (e) {
      if (e is AIException) rethrow;
      throw AIException('网络错误: $e', 0);
    }
  }

  /// 流式发送消息（实时显示）
  Stream<String> sendMessageStream(List<AIMessage> messages) async* {
    try {
      final request = http.Request('POST', Uri.parse(_baseUrl));
      request.headers['Content-Type'] = 'application/json';
      request.headers['Authorization'] = 'Bearer ${_apiKey ?? ''}';
      request.body = jsonEncode({
        'messages': messages.map((m) => m.toJson()).toList(),
        'api_key': _apiKey,
        'stream': true,
      });

      final streamedResponse = await http.Client().send(request);
      
      if (streamedResponse.statusCode != 200) {
        throw AIException('AI服务错误', streamedResponse.statusCode);
      }

      await for (final chunk in streamedResponse.stream.transform(utf8.decoder)) {
        // 解析 SSE 格式数据
        for (final line in chunk.split('\n')) {
          if (line.startsWith('data: ')) {
            final data = line.substring(6);
            if (data == '[DONE]') {
              return;
            }
            try {
              final json = jsonDecode(data);
              if (json['choices']?[0]?['delta']?['content'] != null) {
                yield json['choices'][0]['delta']['content'];
              }
            } catch (_) {}
          }
        }
      }
    } catch (e) {
      throw AIException('流式传输错误: $e', 0);
    }
  }

  /// 快捷问题生成
  List<String> getQuickQuestions(String context) {
    final lowerContext = context.toLowerCase();
    
    if (lowerContext.contains('首页') || lowerContext.contains('概览')) {
      return [
        '分析本月收入趋势',
        '客户增长情况如何',
        '有哪些待处理任务',
        '生成今日简报',
      ];
    }
    
    if (lowerContext.contains('项目')) {
      return [
        'Q2项目进度如何',
        '哪些项目有风险',
        '资源分配建议',
        '下周工作计划',
      ];
    }
    
    if (lowerContext.contains('客户') || lowerContext.contains('分析')) {
      return [
        '客户留存率分析',
        '高价值客户特征',
        '流失原因分析',
        '获客成本趋势',
      ];
    }

    return [
      '分析本月收入趋势',
      '客户增长情况如何',
      '推荐优先处理事项',
      '生成商业洞察报告',
    ];
  }

  /// 生成用户问候语
  String generateGreeting() {
    final hour = DateTime.now().hour;
    String greeting;
    
    if (hour < 6) {
      greeting = '凌晨好';
    } else if (hour < 9) {
      greeting = '早上好';
    } else if (hour < 12) {
      greeting = '上午好';
    } else if (hour < 14) {
      greeting = '中午好';
    } else if (hour < 18) {
      greeting = '下午好';
    } else if (hour < 22) {
      greeting = '晚上好';
    } else {
      greeting = '夜深了';
    }
    
    return '$greeting！我是 BizPilot AI 助手，今天有什么可以帮您的？';
  }
}

/// AI 异常类
class AIException implements Exception {
  final String message;
  final int statusCode;

  AIException(this.message, this.statusCode);

  @override
  String toString() => 'AIException: $message (code: $statusCode)';
}
