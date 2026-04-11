/// 应用常量配置
class AppConstants {
  // 禁止实例化
  AppConstants._();

  // ==================== 应用信息 ====================
  
  /// 应用名称
  static const String appName = 'BizPilot AI';
  
  /// 应用版本
  static const String appVersion = '1.0.0';
  
  /// 应用描述
  static const String appDescription = 'AI驱动的商业指挥中心';

  // ==================== API 配置 ====================
  
  /// API基础URL
  static const String apiBaseUrl = 'https://api.bizpilot.ai';
  
  /// API超时时间(毫秒)
  static const int apiTimeout = 30000;

  // ==================== 本地存储 Keys ====================
  
  /// 用户Token
  static const String keyUserToken = 'user_token';
  
  /// 用户信息
  static const String keyUserInfo = 'user_info';
  
  /// 主题设置
  static const String keyThemeMode = 'theme_mode';
  
  /// 语言设置
  static const String keyLanguage = 'language';
  
  /// 首次启动标记
  static const String keyFirstLaunch = 'first_launch';

  // ==================== 动画时长 ====================
  
  /// 短动画时长(毫秒)
  static const int animationShort = 200;
  
  /// 中动画时长(毫秒)
  static const int animationMedium = 300;
  
  /// 长动画时长(毫秒)
  static const int animationLong = 500;

  // ==================== 布局常量 ====================
  
  /// 卡片圆角
  static const double cardRadius = 16.0;
  
  /// 按钮圆角
  static const double buttonRadius = 12.0;
  
  /// 内边距
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  
  /// 卡片间距
  static const double cardSpacing = 16.0;

  // ==================== 模拟数据 ====================
  
  /// 当前用户名
  static const String mockUserName = '商业精英';
  
  /// 总收入(美元)
  static const double mockTotalRevenue = 48329.0;
  
  /// 收入增长率
  static const double mockRevenueGrowth = 12.5;
  
  /// 客户数量
  static const int mockCustomerCount = 156;
  
  /// 活跃任务数
  static const int mockTaskCount = 42;
  
  /// AI洞察数
  static const int mockInsightCount = 28;
}
