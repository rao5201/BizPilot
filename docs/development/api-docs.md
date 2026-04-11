# BizPilot AI API 接口文档

## 概述

本文档描述 BizPilot AI 平台的 API 接口规范。所有接口采用 RESTful 风格，使用 JSON 格式进行数据交换。

### 基础信息

| 项目 | 说明 |
|------|------|
| 基础 URL | `https://your-project.supabase.co` |
| 认证方式 | Bearer Token (JWT) |
| 内容类型 | `application/json` |
| 字符编码 | UTF-8 |

### 请求头格式

```http
Authorization: Bearer <access_token>
Content-Type: application/json
apikey: <supabase_anon_key>
```

### 响应格式

```json
{
  "data": { },
  "error": null,
  "message": "Success"
}
```

### 错误响应格式

```json
{
  "data": null,
  "error": {
    "code": "ERROR_CODE",
    "message": "错误描述",
    "details": {}
  }
}
```

---

## 1. 认证接口

### 1.1 用户登录

**接口地址**: `POST /auth/v1/token?grant_type=password`

**请求示例**:

```javascript
// Flutter 代码示例
Future<AuthResponse> login(String email, String password) async {
  final response = await supabase.auth.signInWithPassword(
    email: email,
    password: password,
  );
  return response;
}
```

```bash
# cURL 示例
curl -X POST 'https://your-project.supabase.co/auth/v1/token?grant_type=password' \
  -H 'Content-Type: application/json' \
  -H 'apikey: your-anon-key' \
  -d '{
    "email": "user@example.com",
    "password": "your-password"
  }'
```

**请求参数**:

| 参数名 | 类型 | 必填 | 描述 |
|--------|------|------|------|
| email | string | 是 | 用户邮箱 |
| password | string | 是 | 用户密码 |

**响应示例**:

```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer",
  "expires_in": 3600,
  "refresh_token": "d8b7a2c3...",
  "user": {
    "id": "a1b2c3d4-e5f6-7890-abcd-ef1234567890",
    "email": "user@example.com",
    "name": "张三",
    "avatar_url": null,
    "created_at": "2026-01-15T08:30:00.000Z",
    "updated_at": "2026-04-07T10:00:00.000Z"
  }
}
```

**错误码**:

| 错误码 | HTTP 状态码 | 描述 |
|--------|-------------|------|
| INVALID_CREDENTIALS | 400 | 邮箱或密码错误 |
| USER_NOT_FOUND | 404 | 用户不存在 |
| EMAIL_NOT_CONFIRMED | 401 | 邮箱未验证 |

---

### 1.2 用户注册

**接口地址**: `POST /auth/v1/signup`

**请求示例**:

```javascript
// Flutter 代码示例
Future<AuthResponse> register(String email, String password, String name) async {
  final response = await supabase.auth.signUp(
    email: email,
    password: password,
    data: {
      'name': name,
    },
  );
  return response;
}
```

```bash
# cURL 示例
curl -X POST 'https://your-project.supabase.co/auth/v1/signup' \
  -H 'Content-Type: application/json' \
  -H 'apikey: your-anon-key' \
  -d '{
    "email": "newuser@example.com",
    "password": "secure-password",
    "data": {
      "name": "新用户"
    }
  }'
```

**请求参数**:

| 参数名 | 类型 | 必填 | 描述 |
|--------|------|------|------|
| email | string | 是 | 用户邮箱 |
| password | string | 是 | 用户密码 (至少6位) |
| data.name | string | 否 | 用户姓名 |

**响应示例**:

```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer",
  "expires_in": 3600,
  "refresh_token": "a1b2c3d4...",
  "user": {
    "id": "b2c3d4e5-f6a7-8901-bcde-f23456789012",
    "email": "newuser@example.com",
    "name": "新用户",
    "avatar_url": null,
    "created_at": "2026-04-07T21:50:00.000Z",
    "updated_at": "2026-04-07T21:50:00.000Z"
  }
}
```

**错误码**:

| 错误码 | HTTP 状态码 | 描述 |
|--------|-------------|------|
| EMAIL_TAKEN | 400 | 邮箱已被注册 |
| WEAK_PASSWORD | 400 | 密码强度不足 |
| INVALID_EMAIL | 400 | 邮箱格式错误 |

---

### 1.3 退出登录

**接口地址**: `POST /auth/v1/logout`

**请求示例**:

```javascript
// Flutter 代码示例
Future<void> logout() async {
  await supabase.auth.signOut();
}
```

```bash
# cURL 示例
curl -X POST 'https://your-project.supabase.co/auth/v1/logout' \
  -H 'Authorization: Bearer your-access-token' \
  -H 'apikey: your-anon-key'
```

**响应示例**:

```json
{
  "data": null,
  "message": "Successfully logged out"
}
```

---

## 2. 仪表盘接口

### 2.1 获取仪表盘摘要

**接口地址**: `GET /rest/v1/rpc/get_dashboard_summary`

**请求示例**:

```javascript
// Flutter 代码示例
Future<DashboardSummary> getDashboardSummary() async {
  final response = await supabase.rpc('get_dashboard_summary');
  return DashboardSummary.fromJson(response);
}
```

```bash
# cURL 示例
curl -X POST 'https://your-project.supabase.co/rest/v1/rpc/get_dashboard_summary' \
  -H 'Authorization: Bearer your-access-token' \
  -H 'apikey: your-anon-key' \
  -H 'Content-Type: application/json'
```

**响应示例**:

```json
{
  "data": {
    "total_projects": 12,
    "active_projects": 8,
    "completed_projects": 4,
    "total_revenue": 156780.50,
    "monthly_revenue": 28500.00,
    "pending_tasks": 23,
    "completed_tasks": 67,
    "ai_conversations": 45
  }
}
```

---

### 2.2 获取收入数据

**接口地址**: `GET /rest/v1/revenues`

**请求示例**:

```javascript
// Flutter 代码示例
Future<List<Revenue>> getRevenueData({
  DateTime? startDate,
  DateTime? endDate,
}) async {
  final query = supabase
    .from('revenues')
    .select('*')
    .order('recorded_at', ascending: false);
  
  if (startDate != null) {
    query.gte('recorded_at', startDate.toIso8601String());
  }
  if (endDate != null) {
    query.lte('recorded_at', endDate.toIso8601String());
  }
  
  final response = await query;
  return response.map((e) => Revenue.fromJson(e)).toList();
}
```

```bash
# cURL 示例
curl -X GET 'https://your-project.supabase.co/rest/v1/revenues?select=*&order=recorded_at.desc' \
  -H 'Authorization: Bearer your-access-token' \
  -H 'apikey: your-anon-key'
```

**查询参数**:

| 参数名 |类型 | 必填 | 描述 |
|--------|------|------|------|
| select | string | 否 | 选择字段，默认 * |
| order | string | 否 | 排序，如 `recorded_at.desc` |
| amount=gte | number | 否 | 金额大于等于 |
| amount=lte | number | 否 | 金额小于等于 |
| type | string | 否 | 收入类型过滤 |

**响应示例**:

```json
{
  "data": [
    {
      "id": "c3d4e5f6-a7b8-9012-cdef-345678901234",
      "user_id": "a1b2c3d4-e5f6-7890-abcd-ef1234567890",
      "amount": 15000.00,
      "type": "project_income",
      "description": "项目A尾款",
      "recorded_at": "2026-04-01T00:00:00.000Z",
      "created_at": "2026-04-01T10:30:00.000Z"
    },
    {
      "id": "d4e5f6a7-b8c9-0123-def0-456789012345",
      "user_id": "a1b2c3d4-e5f6-7890-abcd-ef1234567890",
      "amount": 8500.50,
      "type": "consulting",
      "description": "咨询服务费",
      "recorded_at": "2026-03-28T00:00:00.000Z",
      "created_at": "2026-03-28T14:20:00.000Z"
    }
  ]
}
```

---

## 3. AI 助手接口

### 3.1 发送 AI 对话

**接口地址**: `POST /functions/v1/ai-chat`

**请求示例**:

```javascript
// Flutter 代码示例
Future<AIChatResponse> sendMessage(String message, List<ChatMessage> history) async {
  final response = await supabase.functions.invoke('ai-chat', body: {
    'message': message,
    'history': history.map((e) => e.toJson()).toList(),
  });
  return AIChatResponse.fromJson(response);
}
```

```bash
# cURL 示例
curl -X POST 'https://your-project.supabase.co/functions/v1/ai-chat' \
  -H 'Authorization: Bearer your-access-token' \
  -H 'Content-Type: application/json' \
  -H 'apikey: your-anon-key' \
  -d '{
    "message": "帮我分析一下这个月的收入趋势",
    "history": [
      {"role": "user", "content": "你好"},
      {"role": "assistant", "content": "你好！有什么可以帮助你的吗？"}
    ]
  }'
```

**请求参数**:

| 参数名 | 类型 | 必填 | 描述 |
|--------|------|------|------|
| message | string | 是 | 用户消息 |
| history | array | 否 | 对话历史 |

**响应示例**:

```json
{
  "data": {
    "id": "e5f6a7b8-c9d0-1234-ef01-567890123456",
    "message": "根据您提供的数据，这个月的收入呈现出稳步增长的趋势...",
    "usage": {
      "prompt_tokens": 120,
      "completion_tokens": 256,
      "total_tokens": 376
    },
    "model": "gpt-4-turbo-preview",
    "created_at": "2026-04-07T21:51:00.000Z"
  }
}
```

---

### 3.2 获取对话历史

**接口地址**: `GET /rest/v1/ai_conversations`

**请求示例**:

```javascript
// Flutter 代码示例
Future<List<AIConversation>> getConversationHistory({
  int limit = 20,
  int offset = 0,
}) async {
  final response = await supabase
    .from('ai_conversations')
    .select('*')
    .order('created_at', ascending: false)
    .range(offset, offset + limit - 1);
  
  return response.map((e) => AIConversation.fromJson(e)).toList();
}
```

```bash
# cURL 示例
curl -X GET 'https://your-project.supabase.co/rest/v1/ai_conversations?select=*&order=created_at.desc&limit=20' \
  -H 'Authorization: Bearer your-access-token' \
  -H 'apikey: your-anon-key'
```

**响应示例**:

```json
{
  "data": [
    {
      "id": "f6a7b8c9-d0e1-2345-f012-678901234567",
      "user_id": "a1b2c3d4-e5f6-7890-abcd-ef1234567890",
      "messages": [
        {
          "role": "user",
          "content": "帮我分析一下这个月的收入趋势",
          "timestamp": "2026-04-07T21:50:00.000Z"
        },
        {
          "role": "assistant",
          "content": "根据您提供的数据...",
          "timestamp": "2026-04-07T21:51:00.000Z"
        }
      ],
      "created_at": "2026-04-07T21:50:00.000Z"
    }
  ]
}
```

---

## 4. 数据分析接口

### 4.1 获取趋势数据

**接口地址**: `GET /rest/v1/rpc/get_trends`

**请求示例**:

```javascript
// Flutter 代码示例
Future<TrendData> getTrends({
  required String period,  // 'daily', 'weekly', 'monthly'
  required int limit,
}) async {
  final response = await supabase.rpc('get_trends', params: {
    'p_period': period,
    'p_limit': limit,
  });
  return TrendData.fromJson(response);
}
```

```bash
# cURL 示例
curl -X POST 'https://your-project.supabase.co/rest/v1/rpc/get_trends' \
  -H 'Authorization: Bearer your-access-token' \
  -H 'Content-Type: application/json' \
  -H 'apikey: your-anon-key' \
  -d '{
    "p_period": "monthly",
    "p_limit": 12
  }'
```

**响应示例**:

```json
{
  "data": {
    "period": "monthly",
    "labels": ["2026-01", "2026-02", "2026-03", "2026-04"],
    "revenue": [25000, 28000, 32000, 28500],
    "expenses": [12000, 14000, 15000, 13500],
    "profit": [13000, 14000, 17000, 15000],
    "projects": [5, 7, 8, 12],
    "tasks": [20, 25, 35, 45]
  }
}
```

---

### 4.2 获取 KPI 指标

**接口地址**: `GET /rest/v1/rpc/get_kpi_metrics`

**请求示例**:

```javascript
// Flutter 代码示例
Future<KPIMetrics> getKPIMetrics() async {
  final response = await supabase.rpc('get_kpi_metrics');
  return KPIMetrics.fromJson(response);
}
```

```bash
# cURL 示例
curl -X POST 'https://your-project.supabase.co/rest/v1/rpc/get_kpi_metrics' \
  -H 'Authorization: Bearer your-access-token' \
  -H 'Content-Type: application/json' \
  -H 'apikey: your-anon-key'
```

**响应示例**:

```json
{
  "data": {
    "revenue_growth": 12.5,
    "project_completion_rate": 85.7,
    "average_project_value": 13065.04,
    "customer_retention_rate": 92.3,
    "net_promoter_score": 78,
    "monthly_recurring_revenue": 45000,
    "burn_rate": 13500,
    "runway_months": 18,
    "team_utilization": 78.5,
    "on_time_delivery_rate": 88.2
  }
}
```

---

## 5. 项目管理接口

### 5.1 获取项目列表

**接口地址**: `GET /rest/v1/projects`

**请求示例**:

```javascript
// Flutter 代码示例
Future<List<Project>> getProjects({
  String? status,
  int page = 1,
  int pageSize = 20,
}) async {
  var query = supabase
    .from('projects')
    .select('*, tasks(count)')
    .order('created_at', ascending: false)
    .range((page - 1) * pageSize, page * pageSize - 1);
  
  if (status != null) {
    query = query.eq('status', status);
  }
  
  final response = await query;
  return response.map((e) => Project.fromJson(e)).toList();
}
```

```bash
# cURL 示例
curl -X GET 'https://your-project.supabase.co/rest/v1/projects?select=*,tasks(count)&order=created_at.desc' \
  -H 'Authorization: Bearer your-access-token' \
  -H 'apikey: your-anon-key'
```

**查询参数**:

| 参数名 | 类型 | 必填 | 描述 |
|--------|------|------|------|
| select | string | 否 | 选择字段 |
| status | string | 否 | 项目状态过滤 |
| priority | string | 否 | 优先级过滤 |
| order | string | 否 | 排序规则 |
| limit | integer | 否 | 每页数量 |
| offset | integer | 否 | 偏移量 |

**响应示例**:

```json
{
  "data": [
    {
      "id": "a7b8c9d0-e1f2-3456-7890-123456789abc",
      "user_id": "a1b2c3d4-e5f6-7890-abcd-ef1234567890",
      "name": "企业官网开发",
      "description": "为ABC公司开发全新的企业官网",
      "status": "in_progress",
      "priority": "high",
      "progress": 65,
      "due_date": "2026-04-30",
      "created_at": "2026-03-15T09:00:00.000Z",
      "updated_at": "2026-04-07T15:30:00.000Z",
      "tasks": {
        "count": 15
      }
    }
  ]
}
```

---

### 5.2 创建项目

**接口地址**: `POST /rest/v1/projects`

**请求示例**:

```javascript
// Flutter 代码示例
Future<Project> createProject(ProjectInput input) async {
  final response = await supabase.from('projects').insert({
    'name': input.name,
    'description': input.description,
    'status': input.status ?? 'planning',
    'priority': input.priority ?? 'medium',
    'due_date': input.dueDate?.toIso8601String().split('T')[0],
  }).select().single();
  
  return Project.fromJson(response);
}
```

```bash
# cURL 示例
curl -X POST 'https://your-project.supabase.co/rest/v1/projects' \
  -H 'Authorization: Bearer your-access-token' \
  -H 'Content-Type: application/json' \
  -H 'apikey: your-anon-key' \
  -d '{
    "name": "新项目",
    "description": "项目描述",
    "status": "planning",
    "priority": "medium",
    "due_date": "2026-05-01"
  }'
```

**请求参数**:

| 参数名 | 类型 | 必填 | 描述 |
|--------|------|------|------|
| name | string | 是 | 项目名称 |
| description | string | 否 | 项目描述 |
| status | string | 否 | 项目状态 |
| priority | string | 否 | 优先级 |
| progress | integer | 否 | 进度 (0-100) |
| due_date | date | 否 | 截止日期 |

**响应示例**:

```json
{
  "data": {
    "id": "b8c9d0e1-f2a3-4567-8901-23456789abcd",
    "user_id": "a1b2c3d4-e5f6-7890-abcd-ef1234567890",
    "name": "新项目",
    "description": "项目描述",
    "status": "planning",
    "priority": "medium",
    "progress": 0,
    "due_date": "2026-05-01",
    "created_at": "2026-04-07T21:52:00.000Z",
    "updated_at": "2026-04-07T21:52:00.000Z"
  }
}
```

---

### 5.3 更新项目

**接口地址**: `PATCH /rest/v1/projects?id=eq.{id}`

**请求示例**:

```javascript
// Flutter 代码示例
Future<Project> updateProject(String id, ProjectInput input) async {
  final response = await supabase
    .from('projects')
    .update({
      'name': input.name,
      'description': input.description,
      'status': input.status,
      'priority': input.priority,
      'progress': input.progress,
      'due_date': input.dueDate?.toIso8601String().split('T')[0],
    })
    .eq('id', id)
    .select()
    .single();
  
  return Project.fromJson(response);
}
```

```bash
# cURL 示例
curl -X PATCH 'https://your-project.supabase.co/rest/v1/projects?id=eq.a7b8c9d0-e1f2-3456-7890-123456789abc' \
  -H 'Authorization: Bearer your-access-token' \
  -H 'Content-Type: application/json' \
  -H 'apikey: your-anon-key' \
  -H 'Prefer: return=representation' \
  -d '{
    "progress": 75,
    "status": "in_progress"
  }'
```

**响应示例**:

```json
{
  "data": {
    "id": "a7b8c9d0-e1f2-3456-7890-123456789abc",
    "user_id": "a1b2c3d4-e5f6-7890-abcd-ef1234567890",
    "name": "企业官网开发",
    "description": "为ABC公司开发全新的企业官网",
    "status": "in_progress",
    "priority": "high",
    "progress": 75,
    "due_date": "2026-04-30",
    "created_at": "2026-03-15T09:00:00.000Z",
    "updated_at": "2026-04-07T21:53:00.000Z"
  }
}
```

---

### 5.4 删除项目

**接口地址**: `DELETE /rest/v1/projects?id=eq.{id}`

**请求示例**:

```javascript
// Flutter 代码示例
Future<void> deleteProject(String id) async {
  await supabase.from('projects').delete().eq('id', id);
}
```

```bash
# cURL 示例
curl -X DELETE 'https://your-project.supabase.co/rest/v1/projects?id=eq.a7b8c9d0-e1f2-3456-7890-123456789abc' \
  -H 'Authorization: Bearer your-access-token' \
  -H 'apikey: your-anon-key'
```

**响应示例**:

```json
{
  "data": null,
  "message": "Project deleted successfully"
}
```

---

## 6. 任务管理接口

### 6.1 获取任务列表

**接口地址**: `GET /rest/v1/tasks`

**请求示例**:

```javascript
// Flutter 代码示例
Future<List<Task>> getTasks({
  String? projectId,
  bool? isCompleted,
  int page = 1,
  int pageSize = 20,
}) async {
  var query = supabase
    .from('tasks')
    .select('*')
    .order('due_date', ascending: true)
    .range((page - 1) * pageSize, page * pageSize - 1);
  
  if (projectId != null) {
    query = query.eq('project_id', projectId);
  }
  if (isCompleted != null) {
    query = query.eq('is_completed', isCompleted);
  }
  
  final response = await query;
  return response.map((e) => Task.fromJson(e)).toList();
}
```

```bash
# cURL 示例
curl -X GET 'https://your-project.supabase.co/rest/v1/tasks?select=*&order=due_date.asc' \
  -H 'Authorization: Bearer your-access-token' \
  -H 'apikey: your-anon-key'
```

---

### 6.2 创建任务

**接口地址**: `POST /rest/v1/tasks`

**请求示例**:

```javascript
// Flutter 代码示例
Future<Task> createTask(TaskInput input) async {
  final response = await supabase.from('tasks').insert({
    'project_id': input.projectId,
    'title': input.title,
    'description': input.description,
    'is_completed': false,
    'due_date': input.dueDate?.toIso8601String().split('T')[0],
  }).select().single();
  
  return Task.fromJson(response);
}
```

```bash
# cURL 示例
curl -X POST 'https://your-project.supabase.co/rest/v1/tasks' \
  -H 'Authorization: Bearer your-access-token' \
  -H 'Content-Type: application/json' \
  -H 'apikey: your-anon-key' \
  -d '{
    "project_id": "a7b8c9d0-e1f2-3456-7890-123456789abc",
    "title": "完成首页设计",
    "description": "完成首页的UI设计和交互原型",
    "due_date": "2026-04-15"
  }'
```

---

### 6.3 更新任务状态

**接口地址**: `PATCH /rest/v1/tasks?id=eq.{id}`

**请求示例**:

```javascript
// Flutter 代码示例
Future<Task> toggleTaskCompletion(String id, bool isCompleted) async {
  final response = await supabase
    .from('tasks')
    .update({'is_completed': isCompleted})
    .eq('id', id)
    .select()
    .single();
  
  return Task.fromJson(response);
}
```

```bash
# cURL 示例
curl -X PATCH 'https://your-project.supabase.co/rest/v1/tasks?id=eq.c9d0e1f2-a3b4-5678-9012-3456789abcde' \
  -H 'Authorization: Bearer your-access-token' \
  -H 'Content-Type: application/json' \
  -H 'apikey: your-anon-key' \
  -H 'Prefer: return=representation' \
  -d '{
    "is_completed": true
  }'
```

---

## 7. 附录

### 7.1 状态枚举值

**项目状态 (status)**:
| 值 | 描述 |
|----|------|
| `planning` | 规划中 |
| `in_progress` | 进行中 |
| `review` | 审核中 |
| `completed` | 已完成 |
| `on_hold` | 暂停 |
| `cancelled` | 已取消 |

**优先级 (priority)**:
| 值 | 描述 |
|----|------|
| `low` | 低 |
| `medium` | 中 |
| `high` | 高 |
| `urgent` | 紧急 |

**收入类型 (type)**:
| 值 | 描述 |
|----|------|
| `project_income` | 项目收入 |
| `consulting` | 咨询费 |
| `subscription` | 订阅费 |
| `other` | 其他 |

### 7.2 HTTP 状态码

| 状态码 | 描述 |
|--------|------|
| 200 | 成功 |
| 201 | 创建成功 |
| 204 | 删除成功 (无返回内容) |
| 400 | 请求参数错误 |
| 401 | 未授权 |
| 403 | 禁止访问 |
| 404 | 资源不存在 |
| 429 | 请求过于频繁 |
| 500 | 服务器内部错误 |

---

**文档版本**: v1.0  
**更新日期**: 2026-04-07  
**维护团队**: BizPilot AI 开发团队
