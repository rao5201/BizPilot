-- ============================================
-- BizPilot AI 数据库初始化脚本
-- 版本: 1.0 | 日期: 2026-04-09
-- ============================================

-- 启用 UUID 扩展
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ============================================
-- 用户表
-- ============================================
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

-- 用户索引
CREATE INDEX idx_users_email ON public.users(email);
CREATE INDEX idx_users_created_at ON public.users(created_at);

-- ============================================
-- 收入表
-- ============================================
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

-- 收入索引
CREATE INDEX idx_revenues_user_id ON public.revenues(user_id);
CREATE INDEX idx_revenues_recorded_at ON public.revenues(recorded_at);
CREATE INDEX idx_revenues_type ON public.revenues(type);

-- ============================================
-- 项目表
-- ============================================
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

-- 项目索引
CREATE INDEX idx_projects_user_id ON public.projects(user_id);
CREATE INDEX idx_projects_status ON public.projects(status);
CREATE INDEX idx_projects_priority ON public.projects(priority);
CREATE INDEX idx_projects_due_date ON public.projects(due_date);

-- ============================================
-- 任务表
-- ============================================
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

-- 任务索引
CREATE INDEX idx_tasks_project_id ON public.tasks(project_id);
CREATE INDEX idx_tasks_assignee_id ON public.tasks(assignee_id);
CREATE INDEX idx_tasks_is_completed ON public.tasks(is_completed);

-- ============================================
-- AI 对话表
-- ============================================
CREATE TABLE IF NOT EXISTS public.ai_conversations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
    title VARCHAR(255),
    messages JSONB DEFAULT '[]',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 对话索引
CREATE INDEX idx_conversations_user_id ON public.ai_conversations(user_id);
CREATE INDEX idx_conversations_created_at ON public.ai_conversations(created_at);

-- ============================================
-- KPI 指标表
-- ============================================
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

-- KPI 索引
CREATE INDEX idx_kpis_user_id ON public.kpis(user_id);
CREATE INDEX idx_kpis_key ON public.kpis(key);

-- ============================================
-- 团队成员表
-- ============================================
CREATE TABLE IF NOT EXISTS public.team_members (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
    email VARCHAR(255) NOT NULL,
    name VARCHAR(255) NOT NULL,
    avatar_url TEXT,
    role VARCHAR(50) DEFAULT 'member',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 团队索引
CREATE INDEX idx_team_members_user_id ON public.team_members(user_id);

-- ============================================
-- 文档扫描表
-- ============================================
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

-- 文档索引
CREATE INDEX idx_documents_user_id ON public.documents(user_id);
CREATE INDEX idx_documents_type ON public.documents(type);

-- ============================================
-- Row Level Security (RLS) 策略
-- ============================================

-- 启用 RLS
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.revenues ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.tasks ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ai_conversations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.kpis ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.team_members ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.documents ENABLE ROW LEVEL SECURITY;

-- 用户表策略
CREATE POLICY "用户只能查看自己的数据" ON public.users
    FOR SELECT USING (auth.uid() = id);

CREATE POLICY "用户只能更新自己的数据" ON public.users
    FOR UPDATE USING (auth.uid() = id);

-- 收入表策略
CREATE POLICY "用户可以管理自己的收入数据" ON public.revenues
    FOR ALL USING (auth.uid() = user_id);

-- 项目表策略
CREATE POLICY "用户可以管理自己的项目" ON public.projects
    FOR ALL USING (auth.uid() = user_id);

-- 任务表策略
CREATE POLICY "用户可以管理自己项目下的任务" ON public.tasks
    FOR ALL USING (
        auth.uid() = (SELECT user_id FROM public.projects WHERE id = tasks.project_id)
    );

-- AI 对话策略
CREATE POLICY "用户可以管理自己的 AI 对话" ON public.ai_conversations
    FOR ALL USING (auth.uid() = user_id);

-- KPI 策略
CREATE POLICY "用户可以管理自己的 KPI" ON public.kpis
    FOR ALL USING (auth.uid() = user_id);

-- 团队成员策略
CREATE POLICY "用户可以管理自己的团队" ON public.team_members
    FOR ALL USING (auth.uid() = user_id);

-- 文档策略
CREATE POLICY "用户可以管理自己的文档" ON public.documents
    FOR ALL USING (auth.uid() = user_id);

-- ============================================
-- 函数：自动更新 updated_at
-- ============================================
CREATE OR REPLACE FUNCTION public.update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 应用触发器
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON public.users
    FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

CREATE TRIGGER update_projects_updated_at BEFORE UPDATE ON public.projects
    FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

CREATE TRIGGER update_tasks_updated_at BEFORE UPDATE ON public.tasks
    FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

CREATE TRIGGER update_conversations_updated_at BEFORE UPDATE ON public.ai_conversations
    FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

CREATE TRIGGER update_kpis_updated_at BEFORE UPDATE ON public.kpis
    FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();

-- ============================================
-- 函数：仪表盘摘要数据
-- ============================================
CREATE OR REPLACE FUNCTION public.get_dashboard_summary(p_user_id UUID)
RETURNS JSON AS $$
DECLARE
    v_total_revenue DECIMAL;
    v_revenue_growth DECIMAL;
    v_customer_count INTEGER;
    v_task_count INTEGER;
    v_insight_count INTEGER;
    v_result JSON;
BEGIN
    -- 计算总收入（最近30天）
    SELECT COALESCE(SUM(amount), 0) INTO v_total_revenue
    FROM public.revenues
    WHERE user_id = p_user_id
    AND recorded_at >= CURRENT_DATE - INTERVAL '30 days';

    -- 计算增长率
    SELECT 
        CASE 
            WHEN SUM(CASE WHEN recorded_at >= CURRENT_DATE - INTERVAL '60 days' AND recorded_at < CURRENT_DATE - INTERVAL '30 days' THEN amount ELSE 0 END) > 0
            THEN (SUM(CASE WHEN recorded_at >= CURRENT_DATE - INTERVAL '30 days' THEN amount ELSE 0 END) - 
                  SUM(CASE WHEN recorded_at >= CURRENT_DATE - INTERVAL '60 days' AND recorded_at < CURRENT_DATE - INTERVAL '30 days' THEN amount ELSE 0 END)) /
                 SUM(CASE WHEN recorded_at >= CURRENT_DATE - INTERVAL '60 days' AND recorded_at < CURRENT_DATE - INTERVAL '30 days' THEN amount ELSE 0 END) * 100
            ELSE 0
        END INTO v_revenue_growth
    FROM public.revenues
    WHERE user_id = p_user_id;

    -- 客户数量
    SELECT COUNT(DISTINCT email) INTO v_customer_count
    FROM public.team_members
    WHERE user_id = p_user_id;

    -- 任务数量
    SELECT COUNT(*) INTO v_task_count
    FROM public.tasks t
    JOIN public.projects p ON t.project_id = p.id
    WHERE p.user_id = p_user_id AND t.is_completed = FALSE;

    -- 洞察数量（基于 AI 对话）
    SELECT COUNT(*) INTO v_insight_count
    FROM public.ai_conversations
    WHERE user_id = p_user_id;

    -- 构建返回结果
    v_result := json_build_object(
        'total_revenue', v_total_revenue,
        'revenue_growth', ROUND(v_revenue_growth, 2),
        'customer_count', v_customer_count,
        'task_count', v_task_count,
        'insight_count', v_insight_count
    );

    RETURN v_result;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- ============================================
-- 存储函数：获取收入趋势
-- ============================================
CREATE OR REPLACE FUNCTION public.get_revenue_trends(
    p_user_id UUID,
    p_days INTEGER DEFAULT 30
)
RETURNS TABLE (
    date DATE,
    amount DECIMAL,
    running_total DECIMAL
) AS $$
BEGIN
    RETURN QUERY
    WITH daily_revenue AS (
        SELECT 
            recorded_at::DATE as date,
            SUM(amount) as amount
        FROM public.revenues
        WHERE user_id = p_user_id
        AND recorded_at >= CURRENT_DATE - (p_days || ' days')::INTERVAL
        GROUP BY recorded_at::DATE
    )
    SELECT 
        d.date,
        COALESCE(d.amount, 0) as amount,
        SUM(COALESCE(d.amount, 0)) OVER (ORDER BY d.date) as running_total
    FROM generate_series(
        CURRENT_DATE - (p_days || ' days')::INTERVAL::DATE,
        CURRENT_DATE,
        '1 day'::INTERVAL
    ) d(date)
    LEFT JOIN daily_revenue r ON d.date = r.date
    ORDER BY d.date;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- ============================================
-- 初始化示例数据（可选，测试用）
-- ============================================
-- INSERT INTO public.users (email, password_hash, name, company_name)
-- VALUES ('demo@bizpilot.ai', '$2a$10$...', 'Alex Johnson', 'TechVista Technologies');
