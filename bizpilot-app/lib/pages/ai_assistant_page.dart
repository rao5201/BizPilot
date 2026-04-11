import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/ai_chat_bubble.dart';

/// AI助手页面
class AIAssistantPage extends StatefulWidget {
  const AIAssistantPage({super.key});

  @override
  State<AIAssistantPage> createState() => _AIAssistantPageState();
}

class _AIAssistantPageState extends State<AIAssistantPage> {
  // 文本控制器
  final TextEditingController _messageController = TextEditingController();
  
  // 消息列表
  final List<_ChatMessage> _messages = [];
  
  // 是否正在加载
  bool _isLoading = false;

  // 快捷问题列表
  final List<String> _quickQuestions = [
    '分析本月收入趋势',
    '项目进度报告',
    '客户增长建议',
    '下周工作安排',
  ];

  @override
  void initState() {
    super.initState();
    // 添加初始欢迎消息
    _addAIResponse(
      '您好！我是 BizPilot AI 助手。我可以帮助您分析业务数据、'
      '生成报告、制定计划。有什么我可以帮您的吗？',
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  /// 添加AI回复
  void _addAIResponse(String message) {
    setState(() {
      _messages.add(_ChatMessage(
        message: message,
        isUser: false,
        time: DateTime.now(),
      ));
    });
  }

  /// 发送消息
  void _sendMessage(String message) {
    if (message.trim().isEmpty) return;

    setState(() {
      _messages.add(_ChatMessage(
        message: message,
        isUser: true,
        time: DateTime.now(),
      ));
      _isLoading = true;
    });

    // 清空输入框
    _messageController.clear();

    // 模拟AI回复
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      _generateAIResponse(message);
    });
  }

  /// 生成AI回复
  void _generateAIResponse(String userMessage) {
    String response;
    
    if (userMessage.contains('收入') || userMessage.contains('趋势')) {
      response = '根据您的数据分析，本月收入达到 \$48,329，较上月增长 12.5%。'
          '增长主要来源于企业客户的新订单。建议持续关注客户转化漏斗，优化获客渠道。';
    } else if (userMessage.contains('项目')) {
      response = '当前您共有 4 个活跃项目：\n'
          '- 移动应用开发：进度 75%\n'
          '- 官网重构项目：进度 45%\n'
          '- 用户增长计划：已完成\n'
          '- 数据分析平台：进度 30%（滞后）';
    } else if (userMessage.contains('客户')) {
      response = '本月新增客户 12 家，总客户数达到 156 家。'
          '客户转化率为 24.5%，较上月提升 5.7%。'
          '建议重点关注企业客户的长期合作价值。';
    } else {
      response = '收到您的消息。我可以帮您分析业务数据、跟踪项目进度、'
          '生成报告等。请问具体需要什么帮助？';
    }

    _addAIResponse(response);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primaryBg,
      appBar: AppBar(
        backgroundColor: AppTheme.primaryBg,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: AppTheme.aiGradient,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.smart_toy_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'AI 助手',
              style: TextStyle(
                color: AppTheme.primaryText,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // 消息列表
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _messages.length + (_isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (_isLoading && index == _messages.length) {
                  return _buildLoadingIndicator();
                }
                final chatMessage = _messages[index];
                return AIChatBubble(
                  message: chatMessage.message,
                  type: chatMessage.isUser 
                      ? ChatBubbleType.user 
                      : ChatBubbleType.ai,
                  time: chatMessage.time,
                );
              },
            ),
          ),
          // 快捷问题
          if (_messages.length <= 2)
            _buildQuickQuestions(),
          // 输入区域
          _buildInputArea(),
        ],
      ),
    );
  }

  /// 构建加载指示器
  Widget _buildLoadingIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: AppTheme.aiGradient,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppTheme.cardBg,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(16),
              ),
              border: Border.all(color: AppTheme.border),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppTheme.accent,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  '正在思考...',
                  style: TextStyle(
                    color: AppTheme.secondaryText,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 构建快捷问题区域
  Widget _buildQuickQuestions() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '快捷问题',
            style: TextStyle(
              color: AppTheme.secondaryText,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _quickQuestions.map((question) {
              return QuickQuestionBubble(
                text: question,
                onTap: () => _sendMessage(question),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  /// 构建输入区域
  Widget _buildInputArea() {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        12,
        16,
        12 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        border: Border(
          top: BorderSide(color: AppTheme.border),
        ),
      ),
      child: Row(
        children: [
          // 输入框
          Expanded(
            child: TextField(
              controller: _messageController,
              style: const TextStyle(color: AppTheme.primaryText),
              decoration: InputDecoration(
                hintText: '输入您的问题...',
                hintStyle: const TextStyle(color: AppTheme.secondaryText),
                filled: true,
                fillColor: AppTheme.primaryBg,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
              onSubmitted: _sendMessage,
            ),
          ),
          const SizedBox(width: 12),
          // 发送按钮
          GestureDetector(
            onTap: () => _sendMessage(_messageController.text),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 聊天消息数据类
class _ChatMessage {
  final String message;
  final bool isUser;
  final DateTime time;

  _ChatMessage({
    required this.message,
    required this.isUser,
    required this.time,
  });
}
