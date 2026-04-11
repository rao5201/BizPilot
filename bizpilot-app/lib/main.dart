import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'theme/app_theme.dart';
import 'utils/routes.dart';
import 'services/supabase_service.dart';

/// Supabase 配置信息
/// 请替换为您自己的 Supabase 项目配置
class SupabaseConfig {
  static const String supabaseUrl = 'https://bafeelbyfmsjspapvtzr.supabase.co';
  static const String supabaseAnonKey = 'sb_publishable_Vsm5CYpOSny-eYcZVEVaeA_JbGjPd-Z';
}

/// BizPilot AI 应用入口
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 初始化 Supabase
  await Supabase.initialize(
    url: SupabaseConfig.supabaseUrl,
    anonKey: SupabaseConfig.supabaseAnonKey,
    debug: true, // 开发模式下启用调试
  );
  
  // 初始化 SupabaseService
  await SupabaseService().init(
    url: SupabaseConfig.supabaseUrl,
    anonKey: SupabaseConfig.supabaseAnonKey,
  );
  
  // 设置系统UI样式
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppTheme.cardBg,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  
  // 锁定屏幕方向为竖屏
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const BizPilotApp());
}

/// BizPilot AI 主应用
class BizPilotApp extends StatelessWidget {
  const BizPilotApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 创建路由配置
    final router = createRouter();

    return MultiProvider(
      providers: [
        // 认证状态提供者
        StreamProvider<AuthState>(
          create: (_) => Supabase.instance.client.auth.onAuthStateChange,
          initialData: AuthState.initial(),
        ),
        // 用户提供者
        Provider<SupabaseClient>(
          create: (_) => Supabase.instance.client,
        ),
      ],
      child: MaterialApp.router(
        // 应用标题
        title: 'BizPilot AI',
        
        // 调试标签
        debugShowCheckedModeBanner: false,
        
        // 应用主题配置
        theme: AppTheme.darkTheme,
        
        // 路由配置
        routerConfig: router,
        
        // 本地化配置
        locale: const Locale('zh', 'CN'),
        
        // 支持的语言
        supportedLocales: const [
          Locale('zh', 'CN'),
          Locale('en', 'US'),
        ],
      ),
    );
  }
}

/// 进度加载Widget
class LoadingWidget extends StatelessWidget {
  final String? message;

  const LoadingWidget({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 加载动画
          SizedBox(
            width: 48,
            height: 48,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          // 加载消息
          if (message != null) ...[
            const SizedBox(height: 16),
            Text(
              message!,
              style: const TextStyle(
                color: AppTheme.secondaryText,
                fontSize: 14,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// 错误页面Widget
class BizPilotErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const BizPilotErrorWidget({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 错误图标
            const Icon(
              Icons.error_outline_rounded,
              color: AppTheme.negative,
              size: 64,
            ),
            const SizedBox(height: 16),
            // 错误消息
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.primaryText,
                fontSize: 16,
              ),
            ),
            // 重试按钮
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('重试'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// 空数据Widget
class EmptyWidget extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final Widget? action;

  const EmptyWidget({
    super.key,
    required this.title,
    this.subtitle,
    this.icon = Icons.inbox_outlined,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 空状态图标
            Icon(
              icon,
              color: AppTheme.secondaryText,
              size: 80,
            ),
            const SizedBox(height: 16),
            // 标题
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.primaryText,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            // 副标题
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTheme.secondaryText,
                  fontSize: 14,
                ),
              ),
            ],
            // 操作按钮
            if (action != null) ...[
              const SizedBox(height: 24),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}
