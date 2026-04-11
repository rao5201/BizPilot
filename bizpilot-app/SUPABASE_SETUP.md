# BizPilot AI - Supabase 数据库设置指南

## 连接信息

```
项目 URL: https://bafeelbyfmsjspapvtzr.supabase.co
Anon Key: sb_publishable_Vsm5CYpOSny-eYcZVEVaeA_JbGjPd-Z
```

## 设置步骤

### 1. 在 Supabase Dashboard 中创建数据库表

访问 https://supabase.com/dashboard/project/bafeelbyfmsjspapvtzr/sql

在 SQL Editor 中执行以下 SQL 脚本：

```sql
-- ============================================
-- BizPilot AI 数据库初始化脚本
-- ============================================

-- 启用 UUID 扩展
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 用户表
CREATE TABLE IF NOT EXISTS public.users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    name VARCHAR(255) NOT NULL,
    avatar_url TEXT,
    company_name VARCHAR(255),
    phone VARCHAR(50),
    role VARCHAR(20) DEFAULT 'user',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 收入表
CREATE TABLE IF NOT EXISTS public.revenues (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
    amount DECIMAL(15, 2) NOT NULL DEFAULT 0,
    currency VARCHAR(10) DEFAULT 'USD',
    type VARCHAR(50) NOT NULL,
    source VARCHAR(100),
    description TEXT,
    recorded_at DATE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 项目表
CREATE TABLE IF NOT EXISTS public.projects (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'active',
    priority VARCHAR(20) DEFAULT 'medium',
    progress INTEGER DEFAULT 0 CHECK (progress >= 0 AND progress <= 100),
    color VARCHAR(20) DEFAULT '#3b82f6',
    due_date DATE,
    completed_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 任务表
CREATE TABLE IF NOT EXISTS public.tasks (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    project_id UUID NOT NULL REFERENCES public.projects(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    priority VARCHAR(20) DEFAULT 'medium',
    assignee_id UUID REFERENCES public.users(id),
    due_date DATE,
    completed_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- AI 对话表
CREATE TABLE IF NOT EXISTS public.ai_conversations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
    title VARCHAR(255),
    messages JSONB DEFAULT '[]',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- KPI 指标表
CREATE TABLE IF NOT EXISTS public.kpis (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    key VARCHAR(100) NOT NULL,
    value DECIMAL(15, 2) DEFAULT 0,
    target DECIMAL(15, 2),
    unit VARCHAR(50) DEFAULT '%',
    icon VARCHAR(50),
    color VARCHAR(20) DEFAULT '#3b82f6',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 团队成员表
CREATE TABLE IF NOT EXISTS public.team_members (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
    email VARCHAR(255) NOT NULL,
    name VARCHAR(255) NOT NULL,
    avatar_url TEXT,
    role VARCHAR(50) DEFAULT 'member',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 文档扫描表
CREATE TABLE IF NOT EXISTS public.documents (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    type VARCHAR(50),
    url TEXT NOT NULL,
    extracted_text TEXT,
    tags JSONB DEFAULT '[]',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 启用 RLS
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.revenues ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.tasks ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ai_conversations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.kpis ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.team_members ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.documents ENABLE ROW LEVEL SECURITY;

-- RLS 策略（允许匿名访问演示数据）
CREATE POLICY "Allow anonymous read" ON public.users FOR SELECT USING (true);
CREATE POLICY "Allow anonymous insert" ON public.users FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow anonymous read" ON public.revenues FOR SELECT USING (true);
CREATE POLICY "Allow anonymous insert" ON public.revenues FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow anonymous read" ON public.projects FOR SELECT USING (true);
CREATE POLICY "Allow anonymous insert" ON public.projects FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow anonymous read" ON public.tasks FOR SELECT USING (true);
CREATE POLICY "Allow anonymous insert" ON public.tasks FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow anonymous read" ON public.ai_conversations FOR SELECT USING (true);
CREATE POLICY "Allow anonymous insert" ON public.ai_conversations FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow anonymous read" ON public.kpis FOR SELECT USING (true);
CREATE POLICY "Allow anonymous insert" ON public.kpis FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow anonymous read" ON public.team_members FOR SELECT USING (true);
CREATE POLICY "Allow anonymous insert" ON public.team_members FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow anonymous read" ON public.documents FOR SELECT USING (true);
CREATE POLICY "Allow anonymous insert" ON public.documents FOR INSERT WITH CHECK (true);
```

### 2. 部署 AI Edge Function

在 Supabase Dashboard 中：
1. 进入 **Edge Functions** 页面
2. 创建新函数 `ai-chat`
3. 复制 `supabase/functions/ai-chat/index.ts` 的内容
4. 添加环境变量 `OPENAI_API_KEY`

### 3. 测试连接

在 Flutter 项目中运行：
```bash
cd C:\Users\Lenovo\Desktop\缓冲区\bizpilot-app
flutter pub get
flutter run
```

## Flutter 代码配置

已更新以下文件：
- `lib/main.dart` - Supabase 初始化配置
- `lib/services/supabase_service.dart` - 数据库服务

## 数据库表结构

| 表名 | 说明 |
|------|------|
| users | 用户信息 |
| revenues | 收入记录 |
| projects | 项目信息 |
| tasks | 任务清单 |
| ai_conversations | AI 对话历史 |
| kpis | KPI 指标 |
| team_members | 团队成员 |
| documents | 文档扫描 |

## 下一步

1. 在 Supabase Dashboard 中执行上面的 SQL
2. 部署 Edge Function
3. 运行 Flutter App 测试
