# BizPilot AI 项目结构文档

## 概述

本文档描述 BizPilot AI 项目的完整目录结构、各模块功能和代码规范。

### 技术栈

| 层级 | 技术 | 版本要求 |
|------|------|----------|
| 框架 | Flutter | 3.19+ |
| 状态管理 | Riverpod | 2.5+ |
| 后端即服务 | Supabase | Latest |
| 图表库 | Chart.js (via fl_chart) | Latest |
| 路由 | go_router | 14+ |
| 国际化 | flutter_localizations | SDK |

---

## 1. 整体目录结构

```
bizpilot-app/
|
├── android/                          # Android 原生配置
│   ├── app/
│   │   ├── src/main/kotlin/         # Kotlin 源码
│   │   └── build.gradle             # 构建配置
│   ├── build.gradle                 # 项目级构建配置
│   ├── settings.gradle              # 设置配置
│   └── gradle.properties            # Gradle 属性
│
├── ios/                              # iOS 原生配置
│   ├── Runner/
│   │   ├── AppDelegate.swift        # 应用代理
│   │   ├── Info.plist               # 应用配置
│   │   └── Runner.entitlements      # 权限配置
│   ├── Runner.xcodeproj/            # Xcode 项目
│   ├── Podfile                      # CocoaPods 依赖
│   └── build.gradle                 # 构建配置
│
├── web/                              # Web 平台配置
│   ├── index.html                   # HTML 入口
│   ├── manifest.json                # PWA 配置
│   ├── icons/                       # 应用图标
│   └── flutter_bootstrap.js         # Flutter Web 引导
│
├── lib/                              # Flutter 核心源码
│   │
│   ├── main.dart                    # 应用入口
│   ├── app.dart                     # App 根组件
│   │
│   ├── config/                      # 全局配置
│   │   ├── theme.dart               # 主题配置
│   │   ├── routes.dart              # 路由配置
│   │   ├── constants.dart           # 常量定义
│   │   └── supabase_config.dart     # Supabase 配置
│   │
│   ├── core/                        # 核心模块
│   │   ├── network/                  # 网络层
│   │   │   ├── api_client.dart       # API 客户端封装
│   │   │   ├── api_response.dart     # API 响应封装
│   │   │   ├── api_exception.dart    # API 异常定义
│   │   │   └── interceptors.dart    # 拦截器
│   │   │
│   │   ├── storage/                  # 本地存储
│   │   │   ├── local_storage.dart    # 本地存储封装
│   │   │   ├── secure_storage.dart   # 安全存储
│   │   │   └── hive_storage.dart     # Hive 缓存
│   │   │
│   │   ├── utils/                    # 工具函数
│   │   │   ├── date_utils.dart       # 日期工具
│   │   │   ├── validators.dart       # 验证器
│   │   │   ├── formatters.dart       # 格式化工具
│   │   │   ├── extensions.dart       # Dart 扩展
│   │   │   └── logger.dart           # 日志工具
│   │   │
│   │   └── constants/                # 常量定义
│   │       ├── api_constants.dart    # API 常量
│   │       ├── app_constants.dart    # 应用常量
│   │       └── storage_keys.dart     # 存储键常量
│   │
│   ├── data/                        # 数据层
│   │   │
│   │   ├── models/                   # 数据模型
│   │   │   ├── user.dart             # 用户模型
│   │   │   ├── user.g.dart           # 用户模型 (json_serializable)
│   │   │   ├── project.dart          # 项目模型
│   │   │   ├── project.g.dart        # 项目模型生成文件
│   │   │   ├── task.dart             # 任务模型
│   │   │   ├── task.g.dart           # 任务模型生成文件
│   │   │   ├── revenue.dart          # 收入模型
│   │   │   ├── revenue.g.dart        # 收入模型生成文件
│   │   │   ├── ai_conversation.dart  # AI 对话模型
│   │   │   └── ai_message.dart       # AI 消息模型
│   │   │
│   │   ├── repositories/             # 数据仓库
│   │   │   ├── auth_repository.dart  # 认证仓库
│   │   │   ├── user_repository.dart  # 用户仓库
│   │   │   ├── project_repository.dart # 项目仓库
│   │   │   ├── task_repository.dart  # 任务仓库
│   │   │   ├── revenue_repository.dart # 收入仓库
│   │   │   ├── analytics_repository.dart # 分析仓库
│   │   │   └── ai_repository.dart    # AI 仓库
│   │   │
│   │   └── providers/# Riverpod Provider
│   │       ├── auth_provider.dart    # 认证 Provider
│   │       ├── user_provider.dart    # 用户 Provider
│   │       ├── project_provider.dart # 项目 Provider
│   │       ├── task_provider.dart    # 任务 Provider
│   │       ├── revenue_provider.dart # 收入 Provider
│   │       ├── analytics_provider.dart # 分析 Provider
│   │       └── ai_provider.dart      # AI Provider
│   │
│   ├── services/                    # 业务服务层
│   │   ├── supabase_service.dart     # Supabase 服务
│   │   ├── auth_service.dart         # 认证服务
│   │   ├── ai_service.dart           # AI 服务
│   │   ├── notification_service.dart # 通知服务
│   │   ├── analytics_service.dart    # 分析服务
│   │   └── export_service.dart       # 导出服务
│   │
│   ├── features/                    # 功能模块
│   │   │
│   │   ├── auth/                     # 认证模块
│   │   │   ├── pages/
│   │   │   │   ├── login_page.dart   # 登录页
│   │   │   │   ├── register_page.dart # 注册页
│   │   │   │   ├── forgot_password_page.dart # 忘记密码页
│   │   │   │   └── splash_page.dart  # 启动页
│   │   │   │
│   │   │   ├── widgets/
│   │   │   │   ├── login_form.dart   # 登录表单
│   │   │   │   ├── register_form.dart # 注册表单
│   │   │   │   └── social_login_buttons.dart # 第三方登录
│   │   │   │
│   │   │   └── providers/
│   │   │       └── auth_provider.dart # 认证状态管理
│   │   │
│   │   ├── dashboard/                # 仪表盘模块
│   │   │   ├── pages/
│   │   │   │   └── dashboard_page.dart # 仪表盘主页
│   │   │   │
│   │   │   ├── widgets/
│   │   │   │   ├── summary_card.dart # 摘要卡片
│   │   │   │   ├── revenue_chart.dart # 收入图表
│   │   │   │   ├── project_progress.dart # 项目进度
│   │   │   │   ├── task_list.dart    # 任务列表
│   │   │   │   └── quick_actions.dart # 快捷操作
│   │   │   │
│   │   │   └── providers/
│   │   │       └── dashboard_provider.dart
│   │   │
│   │   ├── projects/                 # 项目管理模块
│   │   │   ├── pages/
│   │   │   │   ├── projects_page.dart # 项目列表页
│   │   │   │   ├── project_detail_page.dart # 项目详情页
│   │   │   │   ├── project_form_page.dart # 项目表单页
│   │   │   │   └── project_kanban_page.dart # 看板视图页
│   │   │   │
│   │   │   ├── widgets/
│   │   │   │   ├── project_card.dart # 项目卡片
│   │   │   │   ├── project_list_tile.dart # 项目列表项
│   │   │   │   ├── project_form.dart # 项目表单
│   │   │   │   ├── status_badge.dart # 状态标签
│   │   │   │   └── priority_badge.dart # 优先级标签
│   │   │   │
│   │   │   └── providers/
│   │   │       └── project_provider.dart
│   │   │
│   │   ├── tasks/                    # 任务管理模块
│   │   │   ├── pages/
│   │   │   │   ├── tasks_page.dart   # 任务列表页
│   │   │   │   ├── task_detail_page.dart # 任务详情页
│   │   │   │   └── task_form_page.dart # 任务表单页
│   │   │   │
│   │   │   ├── widgets/
│   │   │   │   ├── task_card.dart   # 任务卡片
│   │   │   │   ├── task_checkbox.dart # 任务复选框
│   │   │   │   ├── task_form.dart   # 任务表单
│   │   │   │   └── subtask_list.dart # 子任务列表
│   │   │   │
│   │   │   └── providers/
│   │   │       └── task_provider.dart
│   │   │
│   │   ├── analytics/                # 数据分析模块
│   │   │   ├── pages/
│   │   │   │   ├── analytics_page.dart # 分析主页
│   │   │   │   ├── revenue_page.dart # 收入分析页
│   │   │   │   └── kpi_page.dart    # KPI 指标页
│   │   │   │
│   │   │   ├── widgets/
│   │   │   │   ├── trend_chart.dart # 趋势图表
│   │   │   │   ├── kpi_card.dart    # KPI 卡片
│   │   │   │   ├── pie_chart.dart   # 饼图
│   │   │   │   ├── bar_chart.dart   # 柱状图
│   │   │   │   └── data_table.dart  # 数据表格
│   │   │   │
│   │   │   └── providers/
│   │   │       └── analytics_provider.dart
│   │   │
│   │   ├── ai_chat/                  # AI 助手模块
│   │   │   ├── pages/
│   │   │   │   ├── chat_page.dart   # 对话主页
│   │   │   │   ├── chat_history_page.dart # 历史记录页
│   │   │   │   └── chat_detail_page.dart # 对话详情页
│   │   │   │
│   │   │   ├── widgets/
│   │   │   │   ├── chat_message.dart # 聊天消息
│   │   │   │   ├── chat_input.dart   # 聊天输入框
│   │   │   │   ├── chat_bubble.dart  # 消息气泡
│   │   │   │   ├── typing_indicator.dart # 正在输入指示器
│   │   │   │   └── suggestion_chips.dart # 建议标签
│   │   │   │
│   │   │   └── providers/
│   │   │       └── chat_provider.dart
│   │   │
│   │   ├── revenues/                 # 收入管理模块
│   │   │   ├── pages/
│   │   │   │   ├── revenues_page.dart # 收入列表页
│   │   │   │   ├── revenue_detail_page.dart # 收入详情页
│   │   │   │   └── revenue_form_page.dart # 收入表单页
│   │   │   │
│   │   │   ├── widgets/
│   │   │   │   ├── revenue_card.dart # 收入卡片
│   │   │   │   ├── revenue_chart.dart # 收入图表
│   │   │   │   └── revenue_form.dart # 收入表单
│   │   │   │
│   │   │   └── providers/
│   │   │       └── revenue_provider.dart
│   │   │
│   │   ├── settings/                 # 设置模块
│   │   │   ├── pages/
│   │   │   │   ├── settings_page.dart # 设置主页
│   │   │   │   ├── profile_page.dart # 个人资料页
│   │   │   │   ├── notification_page.dart # 通知设置页
│   │   │   │   └── theme_page.dart   # 主题设置页
│   │   │   │
│   │   │   ├── widgets/
│   │   │   │   ├── settings_tile.dart # 设置项
│   │   │   │   └── profile_avatar.dart # 头像组件
│   │   │   │
│   │   │   └── providers/
│   │   │       └── settings_provider.dart
│   │   │
│   │   └── onboarding/               # 引导模块
│   │       ├── pages/
│   │       │   ├── welcome_page.dart # 欢迎页
│   │       │   └── setup_page.dart   # 初始设置页
│   │       │
│   │       └── widgets/
│   │           └── feature_card.dart # 功能介绍卡片
│   │
│   ├── shared/                      # 共享资源
│   │   │
│   │   ├── widgets/                 # 通用组件
│   │   │   ├── buttons/
│   │   │   │   ├── primary_button.dart # 主按钮
│   │   │   │   ├── secondary_button.dart # 次按钮
│   │   │   │   ├── icon_button.dart  # 图标按钮
│   │   │   │   └── loading_button.dart # 加载按钮
│   │   │   │
│   │   │   ├── inputs/
│   │   │   │   ├── custom_text_field.dart # 文本输入框
│   │   │   │   ├── password_field.dart # 密码输入框
│   │   │   │   ├── search_field.dart  # 搜索框
│   │   │   │   └── date_picker_field.dart # 日期选择器
│   │   │   │
│   │   │   ├── cards/
│   │   │   │   ├── stat_card.dart    # 统计卡片
│   │   │   │   └── info_card.dart    # 信息卡片
│   │   │   │
│   │   │   ├── dialogs/
│   │   │   │   ├── confirm_dialog.dart # 确认对话框
│   │   │   │   ├── loading_dialog.dart # 加载对话框
│   │   │   │   └── error_dialog.dart # 错误对话框
│   │   │   │
│   │   │   ├── charts/
│   │   │   │   ├── line_chart_widget.dart # 折线图
│   │   │   │   ├── bar_chart_widget.dart # 柱状图
│   │   │   │   ├── pie_chart_widget.dart # 饼图
│   │   │   │   └── area_chart_widget.dart # 面积图
│   │   │   │
│   │   │   ├── lists/
│   │   │   │   ├── empty_list.dart   # 空列表
│   │   │   │   ├── loading_list.dart # 加载中列表
│   │   │   │   └── error_list.dart   # 错误列表
│   │   │   │
│   │   │   ├── navigation/
│   │   │   │   ├── app_drawer.dart   # 侧边栏
│   │   │   │   ├── bottom_nav_bar.dart # 底部导航
│   │   │   │   └── breadcrumbs.dart  # 面包屑导航
│   │   │   │
│   │   │   └── feedback/
│   │   │       ├── loading_indicator.dart # 加载指示器
│   │   │       ├── error_view.dart   # 错误视图
│   │   │       ├── empty_view.dart   # 空状态视图
│   │   │       └── toast.dart        # 轻提示
│   │   │
│   │   └── theme/                    # 主题系统
│   │       ├── app_theme.dart        # 应用主题
│   │       ├── app_colors.dart       # 颜色系统
│   │       ├── app_text_styles.dart  # 文字样式
│   │       ├── app_spacing.dart      # 间距系统
│   │       └── app_icons.dart        # 图标定义
│   │
│   └── generated/                    # 生成代码
│       ├── l10n/                    # 国际化生成
│       │   ├── app_localizations.dart
│       │   ├── app_localizations_en.dart
│       │   └── app_localizations_zh.dart
│       └── hive/
│           └── hive_adapters.g.dart # Hive 适配器
│
├── test/                            # 测试文件
│   ├── unit/                        # 单元测试
│   │   ├── models/
│   │   ├── repositories/
│   │   └── services/
│   │
│   ├── widget/                      # 组件测试
│   │   ├── shared/
│   │   └── features/
│   │
│   └── integration/                 # 集成测试
│       └── app_test.dart
│
├── integration_test/                 # 集成测试
│   └── app_test.dart
│
├── pubspec.yaml                     # 项目依赖配置
├── analysis_options.yaml            # 代码分析配置
├── .env.example                     # 环境变量示例
├── .flutter.env                     # Flutter 环境配置
└── README.md                        # 项目说明文档
```

---

## 2. 核心文件详解

### 2.1 main.dart

应用入口文件，负责初始化和启动应用。

```dart
// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';

import 'app.dart';
import 'core/utils/logger.dart';
import 'services/supabase_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 设置系统 UI
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // 设置状态栏样式
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  
  // 初始化日志
  Logger.init();
  
  // 初始化 Supabase
  await SupabaseService.initialize();
  
  // 运行应用
  runApp(
    const ProviderScope(
      child: BizPilotApp(),
    ),
  );
}
```

### 2.2 app.dart

应用根组件，配置主题和路由。

```dart
// lib/app.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'config/routes.dart';
import 'config/theme.dart';
import 'features/auth/providers/auth_provider.dart';
import 'shared/widgets/feedback/loading_indicator.dart';

class BizPilotApp extends ConsumerWidget {
  BizPilotApp({super.key});

  final _router = AppRouter.router;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    
    return MaterialApp.router(
      title: 'BizPilot AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: _router,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('zh', 'CN'),
        Locale('en', 'US'),
      ],
      builder: (context, child) {
        return authState.when(
          data: (_) => child ?? const SizedBox.shrink(),
          loading: () => const Scaffold(
            body: LoadingIndicator(message: 'Loading...'),
          ),
          error: (_, __) => child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
```

### 2.3 路由配置

```dart
// lib/config/routes.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/pages/login_page.dart';
import '../features/auth/pages/register_page.dart';
import '../features/dashboard/pages/dashboard_page.dart';
import '../features/projects/pages/projects_page.dart';
import '../features/projects/pages/project_detail_page.dart';
import '../features/tasks/pages/tasks_page.dart';
import '../features/analytics/pages/analytics_page.dart';
import '../features/ai_chat/pages/chat_page.dart';
import '../features/settings/pages/settings_page.dart';
import 'shell_scaffold.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey =
      GlobalKey<NavigatorState>();
  static final GlobalKey<NavigatorState> _shellNavigatorKey =
      GlobalKey<NavigatorState>();

  static final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/login',
    routes: [
      // 认证路由
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      
      // Shell 路由 (带底部导航)
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => ShellScaffold(child: child),
        routes: [
          GoRoute(path: '/dashboard', builder: (_, __) => const DashboardPage()),
          GoRoute(path: '/projects', builder: (_, __) => const ProjectsPage()),
          GoRoute(
            path: '/projects/:id',
            builder: (_, state) => ProjectDetailPage(
              projectId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(path: '/tasks', builder: (_, __) => const TasksPage()),
          GoRoute(path: '/analytics', builder: (_, __) => const AnalyticsPage()),
          GoRoute(path: '/chat', builder: (_, __) => const ChatPage()),
          GoRoute(path: '/settings', builder: (_, __) => const SettingsPage()),
        ],
      ),
    ],
  );
}
```

---

## 3. 数据模型示例

### 3.1 项目模型

```dart
// lib/data/models/project.dart

import 'package:freezed_annotation/freezed_annotation.dart';
import 'task.dart';

part 'project.freezed.dart';
part 'project.g.dart';

@freezed
class Project with _$Project {
  const factory Project({
    required String id,
    required String userId,
    required String name,
    String? description,
    @Default('planning') String status,
    @Default('medium') String priority,
    @Default(0) int progress,
    String? color,
    double? budget,
    DateTime? startDate,
    DateTime? dueDate,
    DateTime? completedAt,
    String? clientName,
    List<String>? tags,
    @Default({}) Map<String, dynamic> metadata,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Project;

  factory Project.fromJson(Map<String, dynamic> json) =>
      _$ProjectFromJson(json);
}

enum ProjectStatus {
  @JsonValue('planning')
  planning,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('review')
  review,
  @JsonValue('completed')
  completed,
  @JsonValue('on_hold')
  onHold,
  @JsonValue('cancelled')
  cancelled,
}

enum ProjectPriority {
  @JsonValue('low')
  low,
  @JsonValue('medium')
  medium,
  @JsonValue('high')
  high,
  @JsonValue('urgent')
  urgent,
}
```

---

## 4. Repository 模式

### 4.1 项目仓库

```dart
// lib/data/repositories/project_repository.dart

import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/project.dart';
import '../../core/utils/result.dart';

class ProjectRepository {
  final SupabaseClient _client;
  
  ProjectRepository(this._client);
  
  Future<Result<List<Project>>> getProjects({
    String? status,
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      var query = _client
          .from('projects')
          .select('*')
          .order('created_at', ascending: false)
          .range((page - 1) * pageSize, page * pageSize - 1);
      
      if (status != null) {
        query = query.eq('status', status);
      }
      
      final response = await query;
      final projects = response
          .map((e) => Project.fromJson(e))
          .toList();
      
      return Result.success(projects);
    } catch (e) {
      return Result.failure(e.toString());
    }
  }
  
  Future<Result<Project>> getProject(String id) async {
    try {
      final response = await _client
          .from('projects')
          .select()
          .eq('id', id)
          .single();
      
      return Result.success(Project.fromJson(response));
    } catch (e) {
      return Result.failure(e.toString());
    }
  }
  
  Future<Result<Project>> createProject(ProjectInput input) async {
    try {
      final response = await _client
          .from('projects')
          .insert(input.toJson())
          .select()
          .single();
      
      return Result.success(Project.fromJson(response));
    } catch (e) {
      return Result.failure(e.toString());
    }
  }
  
  Future<Result<Project>> updateProject(String id, ProjectInput input) async {
    try {
      final response = await _client
          .from('projects')
          .update(input.toJson())
          .eq('id', id)
          .select()
          .single();
      
      return Result.success(Project.fromJson(response));
    } catch (e) {
      return Result.failure(e.toString());
    }
  }
  
  Future<Result<void>> deleteProject(String id) async {
    try {
      await _client.from('projects').delete().eq('id', id);
      return Result.success(null);
    } catch (e) {
      return Result.failure(e.toString());
    }
  }
}
```

---

## 5. Provider 模式

### 5.1 项目 Provider

```dart
// lib/data/providers/project_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/project.dart';
import '../repositories/project_repository.dart';
import '../../services/supabase_service.dart';

// 仓库 Provider
final projectRepositoryProvider = Provider<ProjectRepository>((ref) {
  return ProjectRepository(SupabaseService.client);
});

// 项目列表 State
class ProjectListState {
  final List<Project> projects;
  final bool isLoading;
  final String? error;
  final int currentPage;
  final bool hasMore;

  const ProjectListState({
    this.projects = const [],
    this.isLoading = false,
    this.error,
    this.currentPage = 1,
    this.hasMore = true,
  });

  ProjectListState copyWith({
    List<Project>? projects,
    bool? isLoading,
    String? error,
    int? currentPage,
    bool? hasMore,
  }) {
    return ProjectListState(
      projects: projects ?? this.projects,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

// 项目列表 Notifier
class ProjectListNotifier extends StateNotifier<ProjectListState> {
  final ProjectRepository _repository;

  ProjectListNotifier(this._repository) : super(const ProjectListState());

  Future<void> loadProjects({bool refresh = false}) async {
    if (state.isLoading) return;
    
    state = state.copyWith(
      isLoading: true,
      currentPage: refresh ? 1 : state.currentPage,
      projects: refresh ? [] : state.projects,
    );

    final result = await _repository.getProjects(
      page: state.currentPage,
    );

    result.fold(
      onSuccess: (projects) {
        state = state.copyWith(
          projects: refresh ? projects : [...state.projects, ...projects],
          isLoading: false,
          hasMore: projects.length >= 20,
          currentPage: state.currentPage + 1,
        );
      },
      onFailure: (error) {
        state = state.copyWith(
          isLoading: false,
          error: error,
        );
      },
    );
  }

  Future<void> refresh() => loadProjects(refresh: true);

  Future<void> loadMore() {
    if (!state.hasMore || state.isLoading) return Future.value();
    return loadProjects();
  }
}

// 项目列表 Provider
final projectListProvider =
    StateNotifierProvider<ProjectListNotifier, ProjectListState>((ref) {
  final repository = ref.watch(projectRepositoryProvider);
  return ProjectListNotifier(repository);
});

// 选中项目 Provider
final selectedProjectProvider = FutureProvider.family<Project?, String>((ref, id) async {
  final repository = ref.watch(projectRepositoryProvider);
  final result = await repository.getProject(id);
  return result.fold(
    onSuccess: (project) => project,
    onFailure: (_) => null,
  );
});
```

---

## 6. 共享组件示例

### 6.1 主按钮组件

```dart
// lib/shared/widgets/buttons/primary_button.dart

import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'loading_indicator.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? icon;

  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isFullWidth = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final button = ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 0,
      ),
      child: isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 20),
                  const SizedBox(width: 8),
                ],
                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
    );

    return isFullWidth
        ? SizedBox(width: double.infinity, child: button)
        : button;
  }
}
```

---

## 7. 资源文件

### 7.1 资源目录结构

```
assets/
├── images/
│   ├── logo.png
│   ├── onboarding/
│   │   ├── welcome_1.png
│   │   ├── welcome_2.png
│   │   └── welcome_3.png
│   └── empty/
│       ├── no_data.png
│       ├── no_projects.png
│       └── no_tasks.png
│
├── icons/
│   ├── app_icon.svg
│   └── feature_icons/
│
└── fonts/
    ├── Poppins/
    └── NotoSansSC/
```

### 7.2 pubspec.yaml 资源声明

```yaml
# pubspec.yaml

flutter:
  uses-material-design: true
  generate: true

  assets:
    - assets/images/
    - assets/images/onboarding/
    - assets/images/empty/
    - assets/icons/

  fonts:
    - family: Poppins
      fonts:
        - asset: assets/fonts/Poppins/Poppins-Regular.ttf
        - asset: assets/fonts/Poppins/Poppins-Medium.ttf
          weight: 500
        - asset: assets/fonts/Poppins/Poppins-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/Poppins/Poppins-Bold.ttf
          weight: 700
```

---

## 8. 环境配置

### 8.1 环境变量文件

```bash
# .env.example

# Supabase Configuration
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=your-anon-key
SUPABASE_SERVICE_KEY=your-service-key

# AI Configuration
OPENAI_API_KEY=your-openai-api-key

# App Configuration
APP_ENV=development
DEBUG_MODE=true

# Analytics
ANALYTICS_ID=your-analytics-id

# Push Notifications
FCM_SERVER_KEY=your-fcm-server-key
```

---

**文档版本**: v1.0  
**更新日期**: 2026-04-07  
**维护团队**: BizPilot AI 开发团队
