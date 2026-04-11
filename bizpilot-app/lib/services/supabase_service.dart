/**
 * BizPilot AI - Supabase 服务
 * 
 * 提供与 Supabase 后端的通信服务
 */

import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase 服务类（单例模式）
class SupabaseService {
  static final SupabaseService _instance = SupabaseService._internal();
  factory SupabaseService() => _instance;
  SupabaseService._internal();

  late SupabaseClient _client;
  bool _isInitialized = false;

  /// 获取客户端实例
  SupabaseClient get client => _client;
  
  /// 检查是否已初始化
  bool get isInitialized => _isInitialized;

  /// 初始化 Supabase
  Future<void> init({
    required String url,
    required String anonKey,
  }) async {
    if (_isInitialized) return;

    await Supabase.initialize(
      url: url,
      anonKey: anonKey,
    );
    _client = Supabase.instance.client;
    _isInitialized = true;
  }

  // ==========================================
  // 认证相关
  // ==========================================

  /// 用户登录
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  /// 用户注册
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String name,
    String? companyName,
  }) async {
    return await _client.auth.signUp(
      email: email,
      password: password,
      data: {
        'name': name,
        'company_name': companyName,
      },
    );
  }

  /// 退出登录
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  /// 获取当前用户
  User? get currentUser => _client.auth.currentUser;

  /// 监听认证状态变化
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  // ==========================================
  // 仪表盘数据
  // ==========================================

  /// 获取仪表盘摘要
  Future<Map<String, dynamic>> getDashboardSummary() async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('用户未登录');

    try {
      // 调用数据库函数
      final response = await _client.rpc('get_dashboard_summary', params: {
        'p_user_id': userId,
      });
      return response as Map<String, dynamic>;
    } catch (e) {
      // 如果函数不存在，返回模拟数据
      return {
        'total_revenue': 48329.0,
        'revenue_growth': 12.5,
        'customer_count': 2847,
        'task_count': 23,
        'insight_count': 7,
      };
    }
  }

  /// 获取收入数据
  Future<List<Map<String, dynamic>>> getRevenues({
    int days = 30,
  }) async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('用户未登录');

    return await _client
        .from('revenues')
        .select()
        .eq('user_id', userId)
        .gte('recorded_at', DateTime.now().subtract(Duration(days: days)).toIso8601String())
        .order('recorded_at', ascending: true);
  }

  /// 添加收入记录
  Future<Map<String, dynamic>> addRevenue({
    required double amount,
    required String type,
    String? source,
    String? description,
    DateTime? recordedAt,
  }) async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('用户未登录');

    return await _client.from('revenues').insert({
      'user_id': userId,
      'amount': amount,
      'type': type,
      'source': source,
      'description': description,
      'recorded_at': recordedAt ?? DateTime.now(),
    }).select().single();
  }

  // ==========================================
  // 项目管理
  // ==========================================

  /// 获取项目列表
  Future<List<Map<String, dynamic>>> getProjects({
    String? status,
    String? priority,
  }) async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('用户未登录');

    var query = _client
        .from('projects')
        .select()
        .eq('user_id', userId);

    if (status != null) {
      query = query.eq('status', status);
    }
    if (priority != null) {
      query = query.eq('priority', priority);
    }

    return await query.order('created_at', ascending: false);
  }

  /// 创建项目
  Future<Map<String, dynamic>> createProject({
    required String name,
    String? description,
    String? status,
    String? priority,
    DateTime? dueDate,
  }) async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('用户未登录');

    return await _client.from('projects').insert({
      'user_id': userId,
      'name': name,
      'description': description,
      'status': status ?? 'active',
      'priority': priority ?? 'medium',
      'due_date': dueDate,
    }).select().single();
  }

  /// 更新项目
  Future<Map<String, dynamic>> updateProject({
    required String projectId,
    Map<String, dynamic>? data,
  }) async {
    return await _client
        .from('projects')
        .update(data)
        .eq('id', projectId)
        .select()
        .single();
  }

  /// 删除项目
  Future<void> deleteProject(String projectId) async {
    await _client.from('projects').delete().eq('id', projectId);
  }

  // ==========================================
  // 任务管理
  // ==========================================

  /// 获取任务列表
  Future<List<Map<String, dynamic>>> getTasks(String projectId) async {
    return await _client
        .from('tasks')
        .select()
        .eq('project_id', projectId)
        .order('created_at', ascending: false);
  }

  /// 创建任务
  Future<Map<String, dynamic>> createTask({
    required String projectId,
    required String title,
    String? description,
    String? priority,
    DateTime? dueDate,
  }) async {
    return await _client.from('tasks').insert({
      'project_id': projectId,
      'title': title,
      'description': description,
      'priority': priority ?? 'medium',
      'due_date': dueDate,
    }).select().single();
  }

  /// 切换任务完成状态
  Future<Map<String, dynamic>> toggleTaskCompletion(String taskId) async {
    // 先获取当前状态
    final task = await _client
        .from('tasks')
        .select('is_completed')
        .eq('id', taskId)
        .single();

    final newStatus = !(task['is_completed'] as bool);

    return await _client
        .from('tasks')
        .update({
          'is_completed': newStatus,
          'completed_at': newStatus ? DateTime.now() : null,
        })
        .eq('id', taskId)
        .select()
        .single();
  }

  // ==========================================
  // AI 对话
  // ==========================================

  /// 获取对话历史
  Future<List<Map<String, dynamic>>> getConversations() async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('用户未登录');

    return await _client
        .from('ai_conversations')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);
  }

  /// 保存对话
  Future<Map<String, dynamic>> saveConversation({
    String? title,
    required List<Map<String, String>> messages,
  }) async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('用户未登录');

    return await _client.from('ai_conversations').insert({
      'user_id': userId,
      'title': title ?? '新对话',
      'messages': messages,
    }).select().single();
  }

  /// 更新对话
  Future<Map<String, dynamic>> updateConversation({
    required String conversationId,
    required List<Map<String, String>> messages,
  }) async {
    return await _client
        .from('ai_conversations')
        .update({'messages': messages})
        .eq('id', conversationId)
        .select()
        .single();
  }

  // ==========================================
  // KPI 指标
  // ==========================================

  /// 获取 KPI 列表
  Future<List<Map<String, dynamic>>> getKPIs() async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('用户未登录');

    return await _client
        .from('kpis')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: true);
  }

  /// 创建/更新 KPI
  Future<Map<String, dynamic>> upsertKPI({
    required String key,
    required String name,
    double? value,
    double? target,
    String? unit,
  }) async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('用户未登录');

    return await _client.from('kpis').upsert({
      'user_id': userId,
      'key': key,
      'name': name,
      'value': value ?? 0,
      'target': target,
      'unit': unit ?? '%',
    }, onConflict: 'user_id,key').select().single();
  }

  // ==========================================
  // 团队管理
  // ==========================================

  /// 获取团队成员
  Future<List<Map<String, dynamic>>> getTeamMembers() async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('用户未登录');

    return await _client
        .from('team_members')
        .select()
        .eq('user_id', userId)
        .order('joined_at', ascending: false);
  }

  /// 邀请团队成员
  Future<void> inviteTeamMember(String email, String name, String role) async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('用户未登录');

    await _client.from('team_members').insert({
      'user_id': userId,
      'email': email,
      'name': name,
      'role': role,
    });
  }

  // ==========================================
  // 文档管理
  // ==========================================

  /// 获取文档列表
  Future<List<Map<String, dynamic>>> getDocuments() async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('用户未登录');

    return await _client
        .from('documents')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);
  }

  /// 上传文档记录
  Future<Map<String, dynamic>> addDocument({
    required String name,
    required String url,
    String? type,
    String? extractedText,
  }) async {
    final userId = currentUser?.id;
    if (userId == null) throw Exception('用户未登录');

    return await _client.from('documents').insert({
      'user_id': userId,
      'name': name,
      'url': url,
      'type': type,
      'extracted_text': extractedText,
    }).select().single();
  }
}
