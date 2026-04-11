# BizPilot AI 数据库设计文档

## 概述

本文档描述 BizPilot AI 平台的数据库架构设计。所有表均使用 PostgreSQL 存储，并通过 Supabase 平台进行管理。

### 数据库基础配置

| 配置项 | 值 |
|--------|-----|
| 数据库引擎 | PostgreSQL 15+ |
| 主键类型 | UUID (uuid-ossp) |
| 时间戳时区 | UTC |
| 字符集 | UTF-8 |
| 排序规则 | en_US.UTF-8 |

### 设计原则

1. **数据完整性**: 所有表都设置主键和外键约束
2. **数据隔离**: 启用 Row Level Security (RLS)
3. **可追溯性**: 记录创建时间和更新时间
4. **扩展性**: 使用 JSONB 存储灵活字段
5. **性能优化**: 合理创建索引

---

## 1. 用户表 (users)

用户表存储所有注册用户的基本信息。

### 表结构

```sql
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email VARCHAR(255) NOT NULL UNIQUE,
    name VARCHAR(100),
    avatar_url VARCHAR(500),
    phone VARCHAR(20),
    company VARCHAR(200),
    job_title VARCHAR(100),
    timezone VARCHAR(50) DEFAULT 'UTC',
    locale VARCHAR(10) DEFAULT 'zh-CN',
    email_verified BOOLEAN DEFAULT FALSE,
    is_active BOOLEAN DEFAULT TRUE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 创建索引
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_created_at ON users(created_at);

-- 创建更新时间触发器
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_users_updated_at
    BEFORE UPDATE ON users
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();
```

### 字段说明

| 字段名 | 类型 | 约束 | 描述 |
|--------|------|------|------|
| id | UUID | PK, DEFAULT uuid_generate_v4() | 用户唯一标识符 |
| email | VARCHAR(255) | NOT NULL, UNIQUE | 用户邮箱 (登录凭证) |
| name | VARCHAR(100) | - | 用户姓名 |
| avatar_url | VARCHAR(500) | - | 头像 URL |
| phone | VARCHAR(20) | - | 联系电话 |
| company | VARCHAR(200) | - | 公司名称 |
| job_title | VARCHAR(100) | - | 职位名称 |
| timezone | VARCHAR(50) | DEFAULT 'UTC' | 时区设置 |
| locale | VARCHAR(10) | DEFAULT 'zh-CN' | 语言设置 |
| email_verified | BOOLEAN | DEFAULT FALSE | 邮箱是否已验证 |
| is_active | BOOLEAN | DEFAULT TRUE | 账户是否激活 |
| last_login_at | TIMESTAMPTZ | - | 最后登录时间 |
| created_at | TIMESTAMPTZ | NOT NULL, DEFAULT NOW() | 创建时间 |
| updated_at | TIMESTAMPTZ | NOT NULL, DEFAULT NOW() | 更新时间 |

### RLS 策略

```sql
-- 启用 RLS
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

-- 用户只能查看自己的信息
CREATE POLICY "users_select_own" ON users
    FOR SELECT USING (auth.uid() = id);

-- 用户只能更新自己的信息
CREATE POLICY "users_update_own" ON users
    FOR UPDATE USING (auth.uid() = id);
```

---

## 2. 收入表 (revenues)

收入表记录所有收入流水。

### 表结构

```sql
CREATE TABLE revenues (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    amount DECIMAL(15, 2) NOT NULL CHECK (amount >= 0),
    type VARCHAR(50) NOT NULL,
    description TEXT,
    category VARCHAR(100),
    client_name VARCHAR(200),
    invoice_number VARCHAR(100),
    recorded_at DATE NOT NULL,
    received_at TIMESTAMPTZ,
    payment_method VARCHAR(50),
    is_recurring BOOLEAN DEFAULT FALSE,
    recurring_frequency VARCHAR(20),
    metadata JSONB DEFAULT '{}',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 创建索引
CREATE INDEX idx_revenues_user_id ON revenues(user_id);
CREATE INDEX idx_revenues_recorded_at ON revenues(recorded_at);
CREATE INDEX idx_revenues_type ON revenues(type);
CREATE INDEX idx_revenues_created_at ON revenues(created_at DESC);

-- 创建复合索引用于常见查询
CREATE INDEX idx_revenues_user_date ON revenues(user_id, recorded_at DESC);

-- 创建触发器
CREATE TRIGGER update_revenues_updated_at
    BEFORE UPDATE ON revenues
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();
```

### 字段说明

| 字段名 | 类型 | 约束 | 描述 |
|--------|------|------|------|
| id | UUID | PK | 收入记录唯一标识符 |
| user_id | UUID | FK → users.id | 用户外键 |
| amount | DECIMAL(15,2) | NOT NULL, CHECK >= 0 | 收入金额 |
| type | VARCHAR(50) | NOT NULL | 收入类型 |
| description | TEXT | - | 收入描述 |
| category | VARCHAR(100) | - | 收入分类 |
| client_name | VARCHAR(200) | - | 客户名称 |
| invoice_number | VARCHAR(100) | - | 发票编号 |
| recorded_at | DATE | NOT NULL | 记录日期 |
| received_at | TIMESTAMPTZ | - | 到账时间 |
| payment_method | VARCHAR(50) | - | 支付方式 |
| is_recurring | BOOLEAN | DEFAULT FALSE | 是否周期性收入 |
| recurring_frequency | VARCHAR(20) | - | 周期频率 |
| metadata | JSONB | DEFAULT '{}' | 扩展元数据 |
| created_at | TIMESTAMPTZ | NOT NULL | 创建时间 |
| updated_at | TIMESTAMPTZ | NOT NULL | 更新时间 |

### 收入类型枚举

```sql
COMMENT ON COLUMN revenues.type IS 'project_income:项目收入, consulting:咨询费, subscription:订阅费, service:服务费, product:产品销售, other:其他';
```

### RLS 策略

```sql
-- 启用 RLS
ALTER TABLE revenues ENABLE ROW LEVEL SECURITY;

-- 用户只能查看自己的收入记录
CREATE POLICY "revenues_select_own" ON revenues
    FOR SELECT USING (auth.uid() = user_id);

-- 用户只能创建自己的收入记录
CREATE POLICY "revenues_insert_own" ON revenues
    FOR INSERT WITH CHECK (auth.uid() = user_id);

-- 用户只能更新自己的收入记录
CREATE POLICY "revenues_update_own" ON revenues
    FOR UPDATE USING (auth.uid() = user_id);

-- 用户只能删除自己的收入记录
CREATE POLICY "revenues_delete_own" ON revenues
    FOR DELETE USING (auth.uid() = user_id);
```

---

## 3. 项目表 (projects)

项目表存储用户的所有项目信息。

### 表结构

```sql
CREATE TABLE projects (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(50) NOT NULL DEFAULT 'planning',
    priority VARCHAR(20) NOT NULL DEFAULT 'medium',
    progress INTEGER NOT NULL DEFAULT 0 CHECK (progress >= 0 AND progress <= 100),
    color VARCHAR(7),
    budget DECIMAL(15, 2),
    start_date DATE,
    due_date DATE,
    completed_at TIMESTAMPTZ,
    client_name VARCHAR(200),
    client_contact VARCHAR(200),
    tags TEXT[],
    metadata JSONB DEFAULT '{}',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 创建索引
CREATE INDEX idx_projects_user_id ON projects(user_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_projects_due_date ON projects(due_date);
CREATE INDEX idx_projects_created_at ON projects(created_at DESC);

-- 创建复合索引
CREATE INDEX idx_projects_user_status ON projects(user_id, status);
CREATE INDEX idx_projects_user_due ON projects(user_id, due_date);

-- 创建触发器
CREATE TRIGGER update_projects_updated_at
    BEFORE UPDATE ON projects
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();
```

### 字段说明

| 字段名 | 类型 | 约束 | 描述 |
|--------|------|------|------|
| id | UUID | PK | 项目唯一标识符 |
| user_id | UUID | FK → users.id | 用户外键 |
| name | VARCHAR(200) | NOT NULL | 项目名称 |
| description | TEXT | - | 项目描述 |
| status | VARCHAR(50) | NOT NULL, DEFAULT 'planning' | 项目状态 |
| priority | VARCHAR(20) | NOT NULL, DEFAULT 'medium' | 优先级 |
| progress | INTEGER | NOT NULL, DEFAULT 0, CHECK 0-100 | 完成进度 |
| color | VARCHAR(7) | - | 项目颜色 (HEX) |
| budget | DECIMAL(15,2) | - | 项目预算 |
| start_date | DATE | - | 开始日期 |
| due_date | DATE | - | 截止日期 |
| completed_at | TIMESTAMPTZ | - | 完成时间 |
| client_name | VARCHAR(200) | - | 客户名称 |
| client_contact | VARCHAR(200) | - | 客户联系方式 |
| tags | TEXT[] | - | 项目标签数组 |
| metadata | JSONB | DEFAULT '{}' | 扩展元数据 |
| created_at | TIMESTAMPTZ | NOT NULL | 创建时间 |
| updated_at | TIMESTAMPTZ | NOT NULL | 更新时间 |

### 项目状态枚举

```sql
COMMENT ON COLUMN projects.status IS 'planning:规划中, in_progress:进行中, review:审核中, completed:已完成, on_hold:暂停, cancelled:已取消';
COMMENT ON COLUMN projects.priority IS 'low:低, medium:中, high:高, urgent:紧急';
```

### RLS 策略

```sql
-- 启用 RLS
ALTER TABLE projects ENABLE ROW LEVEL SECURITY;

-- 用户只能查看自己的项目
CREATE POLICY "projects_select_own" ON projects
    FOR SELECT USING (auth.uid() = user_id);

-- 用户只能创建自己的项目
CREATE POLICY "projects_insert_own" ON projects
    FOR INSERT WITH CHECK (auth.uid() = user_id);

-- 用户只能更新自己的项目
CREATE POLICY "projects_update_own" ON projects
    FOR UPDATE USING (auth.uid() = user_id);

-- 用户只能删除自己的项目
CREATE POLICY "projects_delete_own" ON projects
    FOR DELETE USING (auth.uid() = user_id);
```

---

## 4. 任务表 (tasks)

任务表存储项目下的具体任务。

### 表结构

```sql
CREATE TABLE tasks (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    project_id UUID NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    parent_task_id UUID REFERENCES tasks(id) ON DELETE SET NULL,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    is_completed BOOLEAN NOT NULL DEFAULT FALSE,
    priority VARCHAR(20) DEFAULT 'medium',
    estimated_hours DECIMAL(8, 2),
    actual_hours DECIMAL(8, 2),
    due_date DATE,
    completed_at TIMESTAMPTZ,
    assignee_id UUID REFERENCES users(id) ON DELETE SET NULL,
    tags TEXT[],
    attachments JSONB DEFAULT '[]',
    metadata JSONB DEFAULT '{}',
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 创建索引
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_parent_task_id ON tasks(parent_task_id);
CREATE INDEX idx_tasks_assignee_id ON tasks(assignee_id);
CREATE INDEX idx_tasks_is_completed ON tasks(is_completed);
CREATE INDEX idx_tasks_due_date ON tasks(due_date);
CREATE INDEX idx_tasks_created_at ON tasks(created_at DESC);

-- 创建复合索引
CREATE INDEX idx_tasks_project_completed ON tasks(project_id, is_completed);

-- 创建触发器
CREATE TRIGGER update_tasks_updated_at
    BEFORE UPDATE ON tasks
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();
```

### 字段说明

| 字段名 | 类型 | 约束 | 描述 |
|--------|------|------|------|
| id | UUID | PK | 任务唯一标识符 |
| project_id | UUID | FK → projects.id | 项目外键 |
| parent_task_id | UUID | FK → tasks.id, NULL | 父任务 ID (支持子任务) |
| title | VARCHAR(500) | NOT NULL | 任务标题 |
| description | TEXT | - | 任务描述 |
| is_completed | BOOLEAN | NOT NULL, DEFAULT FALSE | 是否完成 |
| priority | VARCHAR(20) | DEFAULT 'medium' | 优先级 |
| estimated_hours | DECIMAL(8,2) | - | 预估工时 |
| actual_hours | DECIMAL(8,2) | - | 实际工时 |
| due_date | DATE | - | 截止日期 |
| completed_at | TIMESTAMPTZ | - | 完成时间 |
| assignee_id | UUID | FK → users.id, NULL | 负责人 |
| tags | TEXT[] | - | 标签数组 |
| attachments | JSONB | DEFAULT '[]' | 附件列表 |
| metadata | JSONB | DEFAULT '{}' | 扩展元数据 |
| sort_order | INTEGER | DEFAULT 0 | 排序顺序 |
| created_at | TIMESTAMPTZ | NOT NULL | 创建时间 |
| updated_at | TIMESTAMPTZ | NOT NULL | 更新时间 |

### RLS 策略

```sql
-- 启用 RLS
ALTER TABLE tasks ENABLE ROW LEVEL SECURITY;

-- 通过项目间接关联到用户
CREATE POLICY "tasks_select_own" ON tasks
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM projects
            WHERE projects.id = tasks.project_id
            AND projects.user_id = auth.uid()
        )
    );

CREATE POLICY "tasks_insert_own" ON tasks
    FOR INSERT WITH CHECK (
        EXISTS (
            SELECT 1 FROM projects
            WHERE projects.id = tasks.project_id
            AND projects.user_id = auth.uid()
        )
    );

CREATE POLICY "tasks_update_own" ON tasks
    FOR UPDATE USING (
        EXISTS (
            SELECT 1 FROM projects
            WHERE projects.id = tasks.project_id
            AND projects.user_id = auth.uid()
        )
    );

CREATE POLICY "tasks_delete_own" ON tasks
    FOR DELETE USING (
        EXISTS (
            SELECT 1 FROM projects
            WHERE projects.id = tasks.project_id
            AND projects.user_id = auth.uid()
        )
    );
```

---

## 5. AI 对话表 (ai_conversations)

AI 对话表存储用户的 AI 助手对话历史。

### 表结构

```sql
CREATE TABLE ai_conversations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title VARCHAR(200),
    messages JSONB NOT NULL DEFAULT '[]',
    model VARCHAR(50) DEFAULT 'gpt-4-turbo-preview',
    tokens_used INTEGER DEFAULT 0,
    is_starred BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    metadata JSONB DEFAULT '{}',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 创建索引
CREATE INDEX idx_ai_conversations_user_id ON ai_conversations(user_id);
CREATE INDEX idx_ai_conversations_created_at ON ai_conversations(created_at DESC);
CREATE INDEX idx_ai_conversations_is_starred ON ai_conversations(is_starred);

-- GIN 索引用于 JSONB 查询
CREATE INDEX idx_ai_conversations_messages ON ai_conversations USING GIN (messages);

-- 创建触发器
CREATE TRIGGER update_ai_conversations_updated_at
    BEFORE UPDATE ON ai_conversations
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();
```

### 字段说明

| 字段名 | 类型 | 约束 | 描述 |
|--------|------|------|------|
| id | UUID | PK | 对话唯一标识符 |
| user_id | UUID | FK → users.id | 用户外键 |
| title | VARCHAR(200) | - | 对话标题 |
| messages | JSONB | NOT NULL, DEFAULT '[]' | 消息数组 |
| model | VARCHAR(50) | DEFAULT 'gpt-4-turbo-preview' | 使用的 AI 模型 |
| tokens_used | INTEGER | DEFAULT 0 | 消耗的 Token 数量 |
| is_starred | BOOLEAN | DEFAULT FALSE | 是否收藏 |
| tags | TEXT[] | - | 标签数组 |
| metadata | JSONB | DEFAULT '{}' | 扩展元数据 |
| created_at | TIMESTAMPTZ | NOT NULL | 创建时间 |
| updated_at | TIMESTAMPTZ | NOT NULL | 更新时间 |

### messages JSONB 结构示例

```json
[
  {
    "role": "user",
    "content": "帮我分析一下这个月的收入趋势",
    "timestamp": "2026-04-07T21:50:00.000Z",
    "attachments": []
  },
  {
    "role": "assistant",
    "content": "根据您提供的数据，这个月的收入呈现出稳步增长的趋势...",
    "timestamp": "2026-04-07T21:51:00.000Z",
    "model": "gpt-4-turbo-preview",
    "tokens_used": 256
  }
]
```

### RLS 策略

```sql
-- 启用 RLS
ALTER TABLE ai_conversations ENABLE ROW LEVEL SECURITY;

-- 用户只能查看自己的对话
CREATE POLICY "ai_conversations_select_own" ON ai_conversations
    FOR SELECT USING (auth.uid() = user_id);

-- 用户只能创建自己的对话
CREATE POLICY "ai_conversations_insert_own" ON ai_conversations
    FOR INSERT WITH CHECK (auth.uid() = user_id);

-- 用户只能更新自己的对话
CREATE POLICY "ai_conversations_update_own" ON ai_conversations
    FOR UPDATE USING (auth.uid() = user_id);

-- 用户只能删除自己的对话
CREATE POLICY "ai_conversations_delete_own" ON ai_conversations
    FOR DELETE USING (auth.uid() = user_id);
```

---

## 6. 数据库视图

### 6.1 项目统计视图

```sql
CREATE OR REPLACE VIEW project_stats AS
SELECT 
    p.id,
    p.user_id,
    p.name,
    p.status,
    p.progress,
    COUNT(t.id) AS total_tasks,
    COUNT(CASE WHEN t.is_completed THEN 1 END) AS completed_tasks,
    COUNT(CASE WHEN NOT t.is_completed THEN 1 END) AS pending_tasks,
    ROUND(
        COUNT(CASE WHEN t.is_completed THEN 1 END)::NUMERIC / 
        NULLIF(COUNT(t.id), 0) * 100, 
        1
    ) AS completion_rate,
    p.due_date,
    p.created_at
FROM projects p
LEFT JOIN tasks t ON t.project_id = p.id
GROUP BY p.id;
```

### 6.2 月度收入统计视图

```sql
CREATE OR REPLACE VIEW monthly_revenue_stats AS
SELECT 
    user_id,
    DATE_TRUNC('month', recorded_at) AS month,
    type,
    COUNT(*) AS transaction_count,
    SUM(amount) AS total_amount,
    AVG(amount) AS average_amount,
    MAX(amount) AS max_amount,
    MIN(amount) AS min_amount
FROM revenues
GROUP BY user_id, DATE_TRUNC('month', recorded_at), type
ORDER BY month DESC;
```

---

## 7. 存储函数

### 7.1 获取仪表盘摘要

```sql
CREATE OR REPLACE FUNCTION get_dashboard_summary()
RETURNS TABLE (
    total_projects BIGINT,
    active_projects BIGINT,
    completed_projects BIGINT,
    total_revenue DECIMAL,
    monthly_revenue DECIMAL,
    pending_tasks BIGINT,
    completed_tasks BIGINT,
    ai_conversations BIGINT
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        (SELECT COUNT(*) FROM projects WHERE user_id = auth.uid()) AS total_projects,
        (SELECT COUNT(*) FROM projects WHERE user_id = auth.uid() AND status = 'in_progress') AS active_projects,
        (SELECT COUNT(*) FROM projects WHERE user_id = auth.uid() AND status = 'completed') AS completed_projects,
        (SELECT COALESCE(SUM(amount), 0) FROM revenues WHERE user_id = auth.uid()) AS total_revenue,
        (SELECT COALESCE(SUM(amount), 0) FROM revenues WHERE user_id = auth.uid() AND recorded_at >= DATE_TRUNC('month', CURRENT_DATE)) AS monthly_revenue,
        (SELECT COUNT(*) FROM tasks t 
         JOIN projects p ON t.project_id = p.id 
         WHERE p.user_id = auth.uid() AND NOT t.is_completed) AS pending_tasks,
        (SELECT COUNT(*) FROM tasks t 
         JOIN projects p ON t.project_id = p.id 
         WHERE p.user_id = auth.uid() AND t.is_completed) AS completed_tasks,
        (SELECT COUNT(*) FROM ai_conversations WHERE user_id = auth.uid()) AS ai_conversations;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
```

### 7.2 获取趋势数据

```sql
CREATE OR REPLACE FUNCTION get_trends(p_period VARCHAR, p_limit INTEGER)
RETURNS TABLE (
    period_date DATE,
    revenue DECIMAL,
    expenses DECIMAL,
    new_projects INTEGER,
    completed_projects INTEGER,
    new_tasks INTEGER,
    completed_tasks INTEGER
) AS $$
DECLARE
    date_trunc_val VARCHAR;
BEGIN
    -- 确定日期截断单位
    CASE p_period
        WHEN 'daily' THEN date_trunc_val := 'day';
        WHEN 'weekly' THEN date_trunc_val := 'week';
        WHEN 'monthly' THEN date_trunc_val := 'month';
        ELSE date_trunc_val := 'month';
    END CASE;

    RETURN QUERY
    SELECT 
        d.date_series ASperiod_date,
        COALESCE(SUM(r.amount), 0) AS revenue,
        0::DECIMAL AS expenses,  -- 暂不支持支出表
        COALESCE(COUNT(DISTINCT p.id) FILTER (WHERE DATE_TRUNC(date_trunc_val, p.created_at) = d.date_series), 0) AS new_projects,
        COALESCE(COUNT(DISTINCT p.id) FILTER (WHERE p.status = 'completed' AND DATE_TRUNC(date_trunc_val, p.completed_at) = d.date_series), 0) AS completed_projects,
        0::INTEGER AS new_tasks,  -- 暂不支持
        0::INTEGER AS completed_tasks
    FROM generate_series(
        DATE_TRUNC(date_trunc_val, CURRENT_DATE - (p_limit || ' ' || p_period)::INTERVAL),
        DATE_TRUNC(date_trunc_val, CURRENT_DATE),
        ('1 ' || p_period)::INTERVAL
    ) d(date_series)
    LEFT JOIN revenues r ON DATE_TRUNC(date_trunc_val, r.recorded_at) = d.date_series AND r.user_id = auth.uid()
    LEFT JOIN projects p ON p.user_id = auth.uid()
    GROUP BY d.date_series
    ORDER BY d.date_series;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
```

---

## 8. 数据库迁移脚本

### 迁移脚本命名规范

```
{version}_{migration_name}.up.sql   -- 升级脚本
{version}_{migration_name}.down.sql -- 回滚脚本
```

### 示例迁移脚本

**2026040701_add_indexes.up.sql**:

```sql
-- 添加性能优化索引
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_revenues_user_monthly 
ON revenues(user_id, DATE_TRUNC('month', recorded_at));

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_tasks_project_due 
ON tasks(project_id, due_date) WHERE due_date IS NOT NULL;

COMMENT ON INDEX idx_revenues_user_monthly IS '优化月度收入统计查询';
COMMENT ON INDEX idx_tasks_project_due IS '优化项目任务到期查询';
```

**2026040701_add_indexes.down.sql**:

```sql
-- 回滚索引
DROP INDEX IF EXISTS idx_revenues_user_monthly;
DROP INDEX IF EXISTS idx_tasks_project_due;
```

---

## 9. 数据维护

### 9.1 定期维护任务

```sql
-- 清理 30 天前的未使用 AI 对话草稿
DELETE FROM ai_conversations 
WHERE created_at < NOW() - INTERVAL '30 days'
AND metadata->>'is_draft' = 'true';

-- 更新项目统计数据
REFRESH MATERIALIZED VIEW CONCURRENTLY project_stats;
```

### 9.2 备份策略

| 备份类型 | 频率 | 保留时间 |
|----------|------|----------|
| 全量备份 | 每日 | 30 天 |
| 增量备份 | 每小时 | 7 天 |
| WAL 归档 | 持续 | 14 天 |

---

**文档版本**: v1.0  
**更新日期**: 2026-04-07  
**维护团队**: BizPilot AI 开发团队
