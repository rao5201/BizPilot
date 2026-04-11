import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../pages/home_page.dart';
import '../pages/ai_assistant_page.dart';
import '../pages/analytics_page.dart';
import '../pages/projects_page.dart';
import '../pages/more_page.dart';
import '../widgets/bottom_nav_bar.dart';

/// 应用路由配置
class AppRoutes {
  // 禁止实例化
  AppRoutes._();

  // ==================== 路由名称 ====================
  
  /// 首页
  static const String home = '/';
  
  /// AI助手
  static const String aiAssistant = '/ai';
  
  /// 数据分析
  static const String analytics = '/analytics';
  
  /// 项目管理
  static const String projects = '/projects';
  
  /// 更多设置
  static const String more = '/more';

  // ==================== 路由索引 ====================
  
  /// 获取路由对应的导航索引
  static int getIndexFromRoute(String location) {
    switch (location) {
      case home:
        return 0;
      case aiAssistant:
        return 1;
      case analytics:
        return 2;
      case projects:
        return 3;
      case more:
        return 4;
      default:
        return 0;
    }
  }

  /// 根据索引获取路由
  static String getRouteFromIndex(int index) {
    switch (index) {
      case 0:
        return home;
      case 1:
        return aiAssistant;
      case 2:
        return analytics;
      case 3:
        return projects;
      case 4:
        return more;
      default:
        return home;
    }
  }
}

/// Shell路由包装器
/// 提供底部导航栏
class ShellRouteWrapper extends StatelessWidget {
  final Widget child;
  final int currentIndex;

  const ShellRouteWrapper({
    super.key,
    required this.child,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          context.go(AppRoutes.getRouteFromIndex(index));
        },
      ),
    );
  }
}

/// 创建应用路由配置
GoRouter createRouter() {
  return GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      // Shell路由 - 包含底部导航栏
      ShellRoute(
        builder: (context, state, child) {
          return ShellRouteWrapper(
            currentIndex: AppRoutes.getIndexFromRoute(state.matchedLocation),
            child: child,
          );
        },
        routes: [
          // 首页
          GoRoute(
            path: AppRoutes.home,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: HomePage(),
            ),
          ),
          // AI助手
          GoRoute(
            path: AppRoutes.aiAssistant,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: AIAssistantPage(),
            ),
          ),
          // 数据分析
          GoRoute(
            path: AppRoutes.analytics,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: AnalyticsPage(),
            ),
          ),
          // 项目管理
          GoRoute(
            path: AppRoutes.projects,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ProjectsPage(),
            ),
          ),
          // 更多设置
          GoRoute(
            path: AppRoutes.more,
            pageBuilder: (context, state) => const NoTransitionPage(
              child: MorePage(),
            ),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('页面未找到: ${state.uri.path}'),
      ),
    ),
  );
}
