# BizPilot AI 系统架构文档

## 1. 整体架构概览

BizPilot AI 是一款面向企业的智能业务管理平台，采用现代化的技术栈构建，确保高性能、高可用性和优秀的用户体验。

```
+------------------------------------------------------------------+
|                        客户端层 (Client Layer)                      |
|  +------------------+  +------------------+  +------------------+ |
|  |   Flutter Web    |  |  Flutter Mobile |  |   Flutter Desktop | |
|  |  (Chrome/Safari) |  |  (iOS/Android)   |  |   (Windows/Mac)   | |
|  +--------+---------+  +--------+---------+  +--------+---------+ |
|           |                      |                      |          |
+-----------+----------------------+----------------------+----------+
                            |
                            v
+------------------------------------------------------------------+
|                        网络层 (Network Layer)                      |
|  +-------------------------------------------------------------+ |
|  |              HTTPS / WebSocket (wss://)                    | |
|  |              SSL/TLS 1.3 加密传输                            | |
|  +-------------------------------------------------------------+ |
+------------------------------------------------------------------+
                            |
                            v
+------------------------------------------------------------------+
|                        接入层 (Gateway Layer)                      |
|  +-------------------------------------------------------------+ |
|  |  Supabase Edge Functions / Flutter Web Server               | |
|  |  - 认证中间件 (JWT Validation)                               | |
|  |  - 速率限制 (Rate Limiting)                                  | |
|  |  - 请求路由 (API Routing)                                    | |
|  +-------------------------------------------------------------+ |
+------------------------------------------------------------------+
                            |
                            v
+------------------------------------------------------------------+
|                        服务层 (Service Layer)                      |
|  +------------+  +------------+  +------------+  +------------+  |
|  |  认证服务   |  |  业务服务   |  |  AI 服务    |  |  数据服务   |  |
|  | Auth      |  | Business   |  | AI Engine  |  | Analytics  |  |
|  | Service   |  | Service    |  |            |  | Service    |  |
|  +------------+  +------------+  +------------+  +------------+  |
+------------------------------------------------------------------+
                            |
                            v
+------------------------------------------------------------------+
|                        数据层 (Data Layer)                         |
|  +--------------------+    +--------------------+                |
|  |   PostgreSQL       |    |   Supabase Auth    |                |
|  |   (主数据库)        |    |   (用户认证)        |                |
|  +--------------------+    +--------------------+                |
|  +--------------------+    +--------------------+                |
|  |   Realtime        |    |   Storage          |                |
|  |   (实时订阅)       |    |   (文件存储)        |                |
|  +--------------------+    +--------------------+                |
|  +--------------------+                                               |
|  |   OpenAI API       |                                               |
|  |   (AI 能力)        |                                               |
|  +--------------------+                                               |
+------------------------------------------------------------------+
```

## 2. 前端架构 (Flutter)

### 2.1 技术架构

```
lib/
├── main.dart# 应用入口
├── app.dart                     # 应用配置
├── config/                      # 全局配置
│   ├── theme.dart              # 主题配置
│   ├── routes.dart             # 路由配置
│   └── constants.dart          # 常量定义
├── core/                        # 核心模块
│   ├── network/                # 网络层
│   │   ├── api_client.dart     # API 客户端
│   │   ├── api_response.dart   # 响应封装
│   │   └── interceptors.dart   # 拦截器
│   ├── storage/                # 本地存储
│   │   └── local_storage.dart  # 本地存储工具
│   └── utils/                  # 工具函数
│       ├── date_utils.dart     # 日期工具
│       ├── validators.dart      # 验证器
│       └── formatters.dart      # 格式化工具
├── data/                        # 数据层
│   ├── models/                 # 数据模型
│   │   ├── user.dart           # 用户模型
│   │   ├── project.dart        # 项目模型
│   │   ├── task.dart           # 任务模型
│   │   └── revenue.dart        # 收入模型
│   ├── repositories/           # 数据仓库
│   │   ├── auth_repository.dart
│   │   ├── project_repository.dart
│   │   └── analytics_repository.dart
│   └── providers/              # 数据提供者 (Riverpod)
│       ├── auth_provider.dart
│       ├── project_provider.dart
│       └── dashboard_provider.dart
├── features/                    # 功能模块
│   ├── auth/                   # 认证模块
│   │   ├── pages/
│   │   ├── widgets/
│   │   └── providers/
│   ├── dashboard/              # 仪表盘模块
│   │   ├── pages/
│   │   ├── widgets/
│   │   └── providers/
│   ├── projects/               # 项目管理模块
│   ├── tasks/                  # 任务管理模块
│   ├── analytics/              # 数据分析模块
│   └── ai_chat/                # AI 助手模块
└── shared/                      # 共享资源
    ├── widgets/                 # 通用组件
    │   ├── button.dart
    │   ├── card.dart
    │   ├── input.dart
    │   ├── chart.dart
    │   └── loading.dart
    └── utils/
```

### 2.2 状态管理架构

采用 Riverpod 进行状态管理，实现响应式数据流：

```
用户交互
    |
    v
Provider (状态提供者)
    |
    +---> StateNotifierProvider (复杂状态)
    |
    +---> FutureProvider (异步数据)
    |
    +---> StreamProvider (实时数据)
    |
    v
Widget (UI 更新)
```

### 2.3 依赖注入架构

```
Supabase Client (全局单例)
    |
    v
Service Layer (业务服务)
    |
    +---> AuthService (认证服务)
    +---> ProjectService (项目服务)
    +---> AnalyticsService (分析服务)
    +---> AIService (AI 服务)
    |
    v
Repository Layer (数据仓库)
    |
    v
Data Source (数据源)
    |
    +---> Remote Data Source (API 调用)
    +---> Local Data Source (本地缓存)
```

## 3. 后端架构 (Supabase)

### 3.1 Supabase 服务组件

```
+------------------------------------------------------------------+
|                         Supabase Platform                        |
+------------------------------------------------------------------+
|                                                                    |
|  +------------------+  +------------------+  +------------------+ |
|  |   PostgreSQL     |  |    pg_retam      |  |   PostgREST     | |
|  |   数据库引擎       |  |   实时订阅       |  |   REST API      | |
|  +------------------+  +------------------+  +------------------+ |
|                                                                    |
|  +------------------+  +------------------+  +------------------+ |
|  |   GoTrue         |  |   Storage        |  |   Edge Funcs    | |
|  |   认证系统        |  |   文件存储       |  |   边缘函数       | |
|  +------------------+  +------------------+  +------------------+ |
|                                                                    |
|  +------------------+  +------------------+                       |
|  |   Realtime       |  |   Vector        |                       |
|  |   实时通信       |  |   向量数据库     |                       |
|  +------------------+  +------------------+                       |
+------------------------------------------------------------------+
```

### 3.2 数据库架构

```sql
-- 扩展插件
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";

-- Row Level Security (RLS) 策略
-- 所有表默认启用 RLS，确保数据隔离
```

### 3.3 API 架构

Supabase 提供自动生成的 RESTful API：

| 端点 | 方法 | 描述 |
|------|------|------|
| `/rest/v1/users` | GET/POST | 用户管理 |
| `/rest/v1/projects` | GET/POST/PUT/DELETE | 项目管理 |
| `/rest/v1/tasks` | GET/POST/PUT/DELETE | 任务管理 |
| `/rest/v1/revenues` | GET/POST | 收入记录 |
| `/rest/v1/ai_conversations` | GET/POST | AI 对话历史 |

### 3.4 边缘函数架构

```javascript
// supabase/functions/ai-chat/index.ts
// AI 对话处理边缘函数

Deno.serve(async (req) => {
  // 1. 验证 JWT Token
  // 2. 解析请求体
  // 3. 调用 OpenAI API
  // 4. 保存对话历史到数据库
  // 5. 返回响应
})
```

## 4. 数据流设计

### 4.1 用户认证流程

```
用户登录
    |
    v
Flutter App (输入凭证)
    |
    v
Supabase Auth (GoTrue)
    |
    +---> 验证成功 --> 返回 JWT Token
    |
    +---> 验证失败 --> 返回错误信息
    |
    v
Flutter App (存储 Token)
    |
    v
后续请求携带 Token
```

### 4.2 数据请求流程

```
用户操作 (点击按钮/刷新数据)
    |
    v
Riverpod Provider (发起请求)
    |
    v
Repository (数据仓库)
    |
    v
API Client (携带 JWT Token)
    |
    v
Supabase REST API (PostgREST)
    |
    +---> RLS 策略自动应用
    |
    v
PostgreSQL Database
    |
    v
返回数据 (JSON)
    |
    v
Repository (解析数据)
    |
    v
Provider (更新状态)
    |
    v
Widget (自动刷新 UI)
```

### 4.3 AI 对话流程

```
用户输入问题
    |
    v
Flutter App
    |
    v
Supabase Edge Function (ai-chat)
    |
    +---> 1. 验证用户身份
    +---> 2. 获取对话历史
    +---> 3. 构建提示词
    +---> 4. 调用 OpenAI API
    +---> 5. 保存对话到数据库
    |
    v
OpenAI API (GPT-4)
    |
    v
返回 AI 响应
    |
    v
Edge Function (处理响应)
    |
    v
Flutter App (显示结果)
```

### 4.4 实时数据同步

```
数据库变更 (用户 A 修改数据)
    |
    v
PostgreSQL NOTIFY
    |
    v
Supabase Realtime
    |
    v
WebSocket 推送
    |
    v
Flutter App (订阅者)
    |
    v
UI 自动更新
```

## 5. 安全架构

### 5.1 认证安全

```
+-------------------------------------------------------------+
|                        认证层次                              |
+-------------------------------------------------------------+
|                                                              |
|  第一层: 传输层安全 (TLS 1.3)                                  |
|  - HTTPS 强制加密                                            |
|  - 证书验证                                                  |
|                                                              |
|  第二层: 应用层认证 (JWT)                                      |
|  - Access Token (短期, 1小时)                                 |
|  - Refresh Token (长期, 30天)                                 |
|  - Token 签名验证 (RS256)                                     |
|                                                              |
|  第三层: 数据库安全 (RLS)                                      |
|  - Row Level Security                                        |
|  - 基于用户 ID 的数据隔离                                      |
|                                                              |
+-------------------------------------------------------------+
```

### 5.2 数据安全策略

| 安全措施 | 描述 | 实现方式 |
|----------|------|----------|
| 加密传输 | 所有数据传输使用 HTTPS | TLS 1.3 |
| Token 验证 | 请求携带并验证 JWT | Supabase Auth |
| 数据隔离 | 用户只能访问自己的数据 | PostgreSQL RLS |
| SQL 注入防护 | 参数化查询 | PostgREST 自动处理 |
| XSS 防护 | 输入输出编码 | Flutter 默认处理 |
| CORS 控制 | 跨域请求限制 | Supabase 配置 |

### 5.3 RLS 策略示例

```sql
-- 启用 RLS
ALTER TABLE revenues ENABLE ROW LEVEL SECURITY;

-- 用户只能访问自己的收入记录
CREATE POLICY "用户只能查看自己的收入记录"
ON revenues
FOR SELECT
USING (auth.uid() = user_id);

-- 用户只能创建自己的收入记录
CREATE POLICY "用户只能创建自己的收入记录"
ON revenues
FOR INSERT
WITH CHECK (auth.uid() = user_id);
```

### 5.4 API 安全策略

```yaml
# API 速率限制配置
rate_limits:
  # 认证接口
  auth:
    - endpoint: "/auth/login"
      limit: 10/minute
    - endpoint: "/auth/register"
      limit: 5/minute
  
  # 业务接口
  business:
    - endpoint: "/api/*"
      limit: 100/minute
  
  # AI 接口
  ai:
    - endpoint: "/api/ai/*"
      limit: 20/minute
```

## 6. 技术选型理由

### 6.1 Flutter 优势

| 特性 | 说明 |
|------|------|
| 跨平台 | 一次开发，部署到 Web、iOS、Android |
| 性能 | 接近原生应用的性能表现 |
| 热重载 | 开发效率高 |
| 组件丰富 | 大量高质量第三方库 |
| 声明式 UI | 代码简洁易维护 |

### 6.2 Supabase 优势

| 特性 | 说明 |
|------|------|
| 开源 | 无厂商锁定 |
| PostgreSQL | 强大的关系型数据库 |
| 实时订阅 | 内置实时数据同步 |
| 认证系统 | 开箱即用的用户认证 |
| Edge Functions | 边缘计算能力 |

### 6.3 Chart.js 优势

| 特性 | 说明 |
|------|------|
| 易于使用 | 简洁的 API 设计 |
| 响应式 | 自动适配屏幕尺寸 |
| 动画支持 | 丰富的动画效果 |
| 插件生态 | 丰富的扩展插件 |

## 7. 部署架构

```
+------------------+     +------------------+     +------------------+
|   Flutter Web   |     |   Flutter iOS    |     |  Flutter Android |
|   (Firebase)    |     |   (App Store)    |     |   (Play Store)   |
+------------------+     +------------------+     +------------------+
         |                       |                        |
         v                       v                        v
+------------------+     +------------------+     +------------------+
|   Vercel CDN     |     |   TestFlight     |     |   Google Play   |
|   (可选)          |     |   (Beta 测试)    |     |   (正式发布)     |
+------------------+     +------------------+     +------------------+
                                                          |
                                                          v
                                                +------------------+
                                                |   Firebase App   |
                                                |   Distribution   |
                                                |   (内部测试)      |
                                                +------------------+
```

---

**文档版本**: v1.0  
**更新日期**: 2026-04-07  
**维护团队**: BizPilot AI 开发团队
