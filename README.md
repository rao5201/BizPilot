# BizPilot AI

AI驱动的商业指挥中心 - 专为企业家和商业领袖打造的数据分析与管理平台

![BizPilot AI](https://img.shields.io/badge/Status-In%20Development-blue)
![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue)
![Supabase](https://img.shields.io/badge/Supabase-Backend-green)

---

## 🌟 产品介绍

BizPilot AI 是一款 AI 驱动的商业指挥中心应用，帮助企业家和商业领袖：

- 📊 **实时数据仪表盘** - 随时掌握收入、客户和业务动态
- 🤖 **AI 商业助手** - 智能数据分析，提供决策建议
- 📈 **智能分析** - 多维度数据可视化，发现增长机会
- 📋 **项目管理** - 高效管理项目进度和团队协作
- 👥 **团队管理** - 多人实时协作，信息同步
- 📄 **文档扫描** - OCR 文档识别，智能提取信息

---

## 🖥️ 在线预览

| 平台 | 链接 | 说明 |
|-----|------|------|
| 📱 移动端原型 | https://srxk3tbh6qrc.space.minimaxi.com | iOS 18 风格，模拟 iPhone 16 |
| 💻 PC 端原型 | https://jk1n2inbt3ah.space.minimaxi.com | B端 SaaS 风格 |

---

## 📁 项目结构

```
BizPilot/
├── docs/                          # 项目文档
│   ├── prd.md                    # 产品需求文档
│   ├── design/                   # 设计规范
│   │   ├── design-system.md      # 设计系统
│   │   ├── color-palette.md      # 色彩规范
│   │   ├── typography.md          # 字体规范
│   │   ├── components.md          # 组件规范
│   │   └── icons.md              # 图标规范
│   └── development/              # 开发文档
│       ├── architecture.md        # 系统架构
│       ├── api-docs.md           # API 接口文档
│       ├── database-schema.md    # 数据库设计
│       ├── project-structure.md   # 项目结构
│       └── deployment-guide.md    # 部署指南
│
├── prototype-mobile/             # 移动端原型
│   ├── index.html                 # 入口页面
│   └── pages/                    # 页面组件
│       ├── home.html             # 首页仪表盘
│       ├── ai-assistant.html     # AI 助手
│       ├── analytics.html        # 数据分析
│       ├── projects.html         # 项目管理
│       └── more.html            # 更多设置
│
├── prototype-pc/                 # PC 端原型
│   └── index.html                # 单页应用
│
└── bizpilot-app/                # Flutter App 源码
    ├── lib/                      # Dart 源码
    ├── supabase/                 # 后端配置
    ├── pubspec.yaml             # 依赖配置
    └── README.md                # App 说明
```

---

## 🚀 快速开始

### 运行移动端原型

直接在浏览器中打开 `prototype-mobile/index.html`

### 运行 PC 端原型

直接在浏览器中打开 `prototype-pc/index.html`

### 运行 Flutter App

```bash
# 克隆项目
git clone https://github.com/rao5201/BizPilot.git
cd BizPilot/bizpilot-app

# 安装依赖
flutter pub get

# 运行应用
flutter run
```

---

## 🔧 技术栈

| 技术 | 用途 |
|-----|------|
| Flutter | 移动应用开发 |
| Supabase | 后端即服务 (BaaS) |
| Tailwind CSS | 原型样式 |
| Chart.js | 数据可视化 |
| OpenAI API | AI 对话功能 |

---

## 📱 设计特色

- **暗色系专业界面** - 深蓝 (#0f172a) 为主色调
- **iOS 18 风格** - 大圆角、毛玻璃效果
- **数据可视化** - 收入趋势、进度条、KPI 卡片
- **AI 元素** - 机器人图标、对话气泡

---

## 🔐 后端配置

项目使用 Supabase 作为后端服务：

- **URL**: `https://bafeelbyfmsjspapvtzr.supabase.co`
- **文档**: 查看 `bizpilot-app/SUPABASE_SETUP.md`

---

## 📄 许可证

Copyright © 2026 BizPilot AI. All rights reserved.

---

## 👨‍💻 作者

- GitHub: [@rao5201](https://github.com/rao5201)
- 邮箱: support@bizpilot.ai
