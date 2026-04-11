# BizPilot AI - Flutter App

AI驱动的商业指挥中心 - Flutter 移动应用

## 🚀 快速开始

### 环境要求

- Flutter SDK 3.0+
- Dart 3.0+
- Android Studio / VS Code
- Supabase 账户

### 安装依赖

```bash
cd bizpilot-app
flutter pub get
```

### 运行应用

```bash
# Debug 模式
flutter run

# Release 模式
flutter build apk --release
```

## 📱 Supabase 配置

### 连接信息

```
URL: https://bafeelbyfmsjspapvtzr.supabase.co
Anon Key: sb_publishable_Vsm5CYpOSny-eYcZVEVaeA_JbGjPd-Z
```

### 数据库设置

1. 访问 [Supabase Dashboard](https://supabase.com/dashboard/project/bafeelbyfmsjspapvtzr/sql)
2. 在 SQL Editor 中执行 `SUPABASE_SETUP.md` 中的 SQL 脚本
3. 创建所有必要的表

详细说明请查看 [SUPABASE_SETUP.md](SUPABASE_SETUP.md)

## 📁 项目结构

```
bizpilot-app/
├── lib/
│   ├── main.dart                 # 应用入口
│   ├── theme/
│   │   └── app_theme.dart       # 主题配置
│   ├── pages/
│   │   ├── home_page.dart       # 首页仪表盘
│   │   ├── ai_assistant_page.dart # AI 助手
│   │   ├── analytics_page.dart   # 数据分析
│   │   ├── projects_page.dart    # 项目管理
│   │   └── more_page.dart        # 更多设置
│   ├── widgets/
│   │   ├── metric_card.dart     # 指标卡片
│   │   ├── project_card.dart     # 项目卡片
│   │   ├── ai_chat_bubble.dart   # 对话气泡
│   │   └── bottom_nav_bar.dart   # 底部导航
│   ├── services/
│   │   ├── supabase_service.dart # Supabase 服务
│   │   └── ai_service.dart       # AI 服务
│   ├── models/
│   │   ├── user_model.dart       # 用户模型
│   │   ├── revenue_model.dart     # 收入模型
│   │   └── project_model.dart     # 项目模型
│   └── utils/
│       ├── routes.dart           # 路由配置
│       └── constants.dart       # 常量配置
├── supabase/
│   ├── config.toml              # Supabase 配置
│   ├── migrations/
│   │   └── 001_initial_schema.sql # 数据库迁移
│   └── functions/
│       └── ai-chat/
│           └── index.ts          # AI Edge Function
└── docs/
    ├── design/                  # 设计规范
    └── development/             # 开发文档
```

## ✨ 功能特性

- 📊 **收入仪表盘** - 实时查看收入数据和趋势
- 🤖 **AI 商业助手** - 智能数据分析和建议
- 📈 **智能分析** - 多维度数据可视化
- 📋 **项目管理** - 任务分配和进度追踪
- 👥 **团队协作** - 多人实时协作
- 📄 **文档扫描** - OCR 文档识别
- ⚙️ **自定义 KPI** - 灵活的指标配置

## 🎨 设计规范

遵循 iOS 18 暗色系设计风格：

- 主背景色: #0f172a (Slate 900)
- 卡片背景: #1e293b (Slate 800)
- 品牌强调: #3b82f6 (Blue 500)
- 正向指标: #22c55e (Green 500)
- 负向指标: #ef4444 (Red 500)

详细规范请查看 `docs/design/` 目录

## 📚 相关文档

| 文档 | 说明 |
|------|------|
| [SUPABASE_SETUP.md](SUPABASE_SETUP.md) | Supabase 数据库设置指南 |
| [docs/prd.md](../docs/prd.md) | 产品需求文档 |
| [docs/design/](docs/design/) | 设计规范文档 |
| [docs/development/](docs/development/) | 开发技术文档 |

## 🔧 开发指南

### 添加新页面

1. 在 `lib/pages/` 创建页面文件
2. 在 `lib/utils/routes.dart` 添加路由
3. 更新底部导航栏

### 添加新组件

1. 在 `lib/widgets/` 创建组件文件
2. 遵循设计规范中的组件规范

### API 调用

使用 `SupabaseService` 类的封装方法：

```dart
// 获取项目列表
final projects = await SupabaseService().getProjects();

// 创建新项目
final newProject = await SupabaseService().createProject(
  name: '新项目',
  description: '项目描述',
);
```

## 📄 许可证

Copyright © 2026 BizPilot AI. All rights reserved.
