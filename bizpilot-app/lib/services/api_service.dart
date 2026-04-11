import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';

/// API服务类
/// 处理所有网络请求，包括 Dio 配置和 Supabase 集成
class ApiService {
  // 单例模式
  static ApiService? _instance;
  static ApiService get instance => _instance ??= ApiService._();

  late final Dio _dio;
  String? _authToken;

  ApiService._() {
    _dio = _createDio();
  }

  /// 创建Dio实例并配置
  Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.apiBaseUrl,
        connectTimeout: Duration(milliseconds: AppConstants.apiTimeout),
        receiveTimeout: Duration(milliseconds: AppConstants.apiTimeout),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // 添加拦截器
    dio.interceptors.add(
      InterceptorsWrapper(
        // 请求拦截
        onRequest: (options, handler) {
          // 添加认证Token
          if (_authToken != null) {
            options.headers['Authorization'] = 'Bearer $_authToken';
          }
          print('>>> 请求: ${options.method} ${options.path}');
          return handler.next(options);
        },
        // 响应拦截
        onResponse: (response, handler) {
          print('<<< 响应: ${response.statusCode} ${response.requestOptions.path}');
          return handler.next(response);
        },
        // 错误拦截
        onError: (error, handler) {
          print('!!! 错误: ${error.message}');
          _handleError(error);
          return handler.next(error);
        },
      ),
    );

    return dio;
  }

  /// 设置认证Token
  void setAuthToken(String token) {
    _authToken = token;
  }

  /// 清除认证Token
  void clearAuthToken() {
    _authToken = null;
  }

  /// 处理API错误
  void _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        print('连接超时');
        break;
      case DioExceptionType.sendTimeout:
        print('发送超时');
        break;
      case DioExceptionType.receiveTimeout:
        print('接收超时');
        break;
      case DioExceptionType.badResponse:
        _handleBadResponse(error.response);
        break;
      case DioExceptionType.cancel:
        print('请求取消');
        break;
      case DioExceptionType.connectionError:
        print('连接错误');
        break;
      default:
        print('未知错误');
    }
  }

  /// 处理错误响应
  void _handleBadResponse(Response? response) {
    if (response == null) return;
    
    switch (response.statusCode) {
      case 400:
        print('请求参数错误');
        break;
      case 401:
        print('未授权，请重新登录');
        // 可以触发重新登录逻辑
        break;
      case 403:
        print('禁止访问');
        break;
      case 404:
        print('资源不存在');
        break;
      case 500:
        print('服务器内部错误');
        break;
      default:
        print('请求失败: ${response.statusCode}');
    }
  }

  // ==================== API方法 ====================

  /// GET请求
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.get<T>(
      path,
      queryParameters: queryParameters,
      options: options,
    );
  }

  /// POST请求
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  /// PUT请求
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.put<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  /// DELETE请求
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.delete<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  // ==================== 业务API ====================

  /// 获取收入数据
  Future<Map<String, dynamic>> getRevenueData() async {
    // 模拟数据返回
    await Future.delayed(const Duration(milliseconds: 500));
    return {
      'total_revenue': 48329.0,
      'growth_rate': 12.5,
      'target_revenue': 50000.0,
      'currency': 'USD',
      'updated_at': DateTime.now().toIso8601String(),
    };
  }

  /// 获取项目列表
  Future<List<Map<String, dynamic>>> getProjects() async {
    // 模拟数据返回
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      {
        'id': '1',
        'name': '移动应用开发',
        'status': 'inProgress',
        'progress': 75,
        'start_date': '2024-01-15',
        'due_date': '2024-03-30',
        'assignee': '张三',
        'color_value': 0xFF3b82f6,
      },
      {
        'id': '2',
        'name': '官网重构项目',
        'status': 'inProgress',
        'progress': 45,
        'start_date': '2024-02-01',
        'due_date': '2024-04-15',
        'assignee': '李四',
        'color_value': 0xFF8b5cf6,
      },
      {
        'id': '3',
        'name': '用户增长计划',
        'status': 'completed',
        'progress': 100,
        'start_date': '2024-01-01',
        'due_date': '2024-02-28',
        'assignee': '王五',
        'color_value': 0xFF22c55e,
      },
      {
        'id': '4',
        'name': '数据分析平台',
        'status': 'paused',
        'progress': 30,
        'start_date': '2024-02-15',
        'due_date': '2024-05-01',
        'assignee': '赵六',
        'color_value': 0xFFf59e0b,
      },
    ];
  }

  /// 获取AI洞察
  Future<List<Map<String, dynamic>>> getAIInsights() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      {
        'id': '1',
        'title': '收入增长分析',
        'content': '本月收入增长12.5%，主要来源于新客户订单。',
        'type': 'positive',
        'created_at': DateTime.now().toIso8601String(),
      },
      {
        'id': '2',
        'title': '项目风险提示',
        'content': '数据分析平台项目进度滞后，建议增加资源投入。',
        'type': 'warning',
        'created_at': DateTime.now().toIso8601String(),
      },
    ];
  }

  // ==================== 本地存储 ====================

  /// 保存Token到本地
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.keyUserToken, token);
    setAuthToken(token);
  }

  /// 获取本地保存的Token
  Future<String?> getSavedToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(AppConstants.keyUserToken);
    if (token != null) {
      setAuthToken(token);
    }
    return token;
  }

  /// 清除本地Token
  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.keyUserToken);
    clearAuthToken();
  }
}
