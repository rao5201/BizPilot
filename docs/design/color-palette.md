# BizPilot AI 色彩规范

## 1. 色彩系统概述

BizPilot AI 采用深色主题设计，以深蓝灰色为基调，搭配蓝色品牌色和语义化色彩系统，营造专业、智能、可信赖的商业氛围。

### 1.1 色彩原则

- **克制用色**：主色调不超过 3 种，避免视觉疲劳
- **语义明确**：每种颜色都有明确的含义和用途
- **对比度优先**：确保所有文本符合 WCAG AA 标准
- **渐进增强**：支持 `prefers-color-scheme` 媒体查询

---

## 2. 主色 (Primary Colors)

主色定义了产品的整体视觉基调，采用深蓝灰色系。

### 2.1 背景色

| 色值 | 变量名 | 用途 | 示例 |
|------|--------|------|------|
| `#0f172a` | `--color-bg-base` | 页面背景主色 | 页面最底层背景 |
| `#1e293b` | `--color-bg-surface` | 卡片、面板背景 | 卡片、弹窗、侧边栏 |
| `#334155` | `--color-bg-elevated` | 悬浮层背景 | 下拉菜单、工具提示 |

```css
:root {
  --color-bg-base: #0f172a;      /* 页面背景 */
  --color-bg-surface: #1e293b;   /* 卡片背景 */
  --color-bg-elevated: #334155; /* 悬浮层 */
  --color-bg-overlay: rgba(15, 23, 42, 0.8); /* 遮罩层 */
}
```

**视觉示例：**

```
┌────────────────────────────────────────────────────────────┐
│ ████████████████████████████████████████████████████████  │ ← #0f172a 页面背景
│                                                            │
│  ┌──────────────────────────────────────────────────────┐  │
│  │ ██████████████████████████████████████████████████    │ ← #1e293b 卡片背景
│  │ ██                                                  ██│
│  │ ██    卡片内容区域                                    ██│
│  │ ██                                                   ██│
│  │ ██  ┌─────────────────────────────────────────┐     ██│
│  │ ██  │ ██████████████████████████████████████    │     ██│ ← #334155 悬浮层
│  │ ██  │ ██  下拉菜单内容                         ██│     ██│
│  │ ██  │ ██████████████████████████████████████    │     ██│
│  │ ██  └─────────────────────────────────────────┘     ██│
│  │ ██                                                  ██│
│  └──────────────────────────────────────────────────────┘  │
│                                                            │
└────────────────────────────────────────────────────────────┘
```

### 2.2 边框与分隔线

| 色值 | 变量名 | 用途 | 对比度 |
|------|--------|------|--------|
| `#334155` | `--color-border-default` | 默认边框 | 7.2:1 |
| `#475569` | `--color-border-strong` | 强调边框 | 6.1:1 |
| `#1e293b` | `--color-border-subtle` | 细微分隔线 | 12.1:1 |

```css
:root {
  --color-border-default: #334155;
  --color-border-strong: #475569;
  --color-border-subtle: #1e293b;
}
```

**使用示例：**

```html
<!-- 默认边框 -->
<div class="card" style="border: 1px solid #334155;">
  默认卡片
</div>

<!-- 强调边框 -->
<div class="card highlighted" style="border: 1px solid #475569;">
  高亮卡片
</div>

<!-- 细微分隔线 -->
<hr style="border: none; border-top: 1px solid #1e293b; margin: 16px 0;">
```

---

## 3. 文字色 (Typography Colors)

文字色系统确保内容的可读性和视觉层次。

### 3.1 文字层级

| 色值 | 变量名 | 用途 | 对比度 | 适用场景 |
|------|--------|------|--------|----------|
| `#f8fafc` | `--color-text-primary` | 主文字 | 15.8:1 | 标题、重要数据 |
| `#e2e8f0` | `--color-text-secondary` | 次要文字 | 10.5:1 | 正文内容 |
| `#94a3b8` | `--color-text-muted` | 辅助文字 | 5.9:1 | 标签、说明 |
| `#64748b` | `--color-text-placeholder` | 占位符文字 | 4.7:1 | 输入框占位符 |

```css
:root {
  --color-text-primary: #f8fafc;
  --color-text-secondary: #e2e8f0;
  --color-text-muted: #94a3b8;
  --color-text-placeholder: #64748b;
}
```

**文字层级示例：**

```html
<div style="background: #1e293b; padding: 24px; border-radius: 8px;">
  <h1 style="color: #f8fafc; font-size: 32px; margin: 0 0 8px 0;">
    主标题 - Primary
  </h1>
  <p style="color: #e2e8f0; font-size: 16px; margin: 0 0 12px 0;">
    正文内容 - Secondary
  </p>
  <p style="color: #94a3b8; font-size: 14px; margin: 0 0 8px 0;">
    辅助说明 - Muted
  </p>
  <input 
    type="text" 
    placeholder="请输入内容..." 
    style="
      background: #0f172a;
      color: #f8fafc;
      border: 1px solid #334155;
      padding: 12px;
      border-radius: 6px;
    "
  />
  <p style="color: #64748b; font-size: 12px; margin: 8px 0 0 0;">
    提示文字 - Placeholder
  </p>
</div>
```

### 3.2 深色背景上的文字

| 背景色 | 最佳文字色 | 对比度 |
|--------|-----------|--------|
| `#0f172a` | `#f8fafc` | 15.8:1 |
| `#1e293b` | `#f8fafc` | 14.5:1 |
| `#334155` | `#f8fafc` | 8.2:1 |

---

## 4. 强调色 (Accent Colors)

强调色用于品牌识别和交互反馈。

### 4.1 品牌色系

| 色值 | 变量名 | 用途 | 状态 |
|------|--------|------|------|
| `#3b82f6` | `--color-accent` | 品牌主色 | 默认 |
| `#60a5fa` | `--color-accent-hover` | 悬停状态 | hover |
| `#2563eb` | `--color-accent-active` | 按下状态 | active |
| `#1d4ed8` | `--color-accent-disabled` | 禁用状态 | disabled |

```css
:root {
  --color-accent: #3b82f6;
  --color-accent-hover: #60a5fa;
  --color-accent-active: #2563eb;
  --color-accent-disabled: #1d4ed8;
  
  /* 透明度变体 */
  --color-accent-10: rgba(59, 130, 246, 0.1);
  --color-accent-20: rgba(59, 130, 246, 0.2);
  --color-accent-50: rgba(59, 130, 246, 0.5);
}
```

**品牌色应用示例：**

```html
<!-- 品牌色按钮 -->
<button style="
  background: #3b82f6;
  color: #f8fafc;
  padding: 12px 24px;
  border-radius: 8px;
  border: none;
  font-weight: 500;
  cursor: pointer;
">
  主要按钮
</button>

<!-- 悬停效果 -->
<button style="
  background: #60a5fa;
  color: #f8fafc;
  padding: 12px 24px;
  border-radius: 8px;
  border: none;
  font-weight: 500;
">
  悬停状态 (hover)
</button>

<!-- 按下效果 -->
<button style="
  background: #2563eb;
  color: #f8fafc;
  padding: 12px 24px;
  border-radius: 8px;
  border: none;
  font-weight: 500;
">
  按下状态 (active)
</button>

<!-- 品牌色强调背景 -->
<div style="
  background: rgba(59, 130, 246, 0.1);
  border: 1px solid rgba(59, 130, 246, 0.3);
  padding: 16px;
  border-radius: 8px;
">
  <span style="color: #60a5fa;">AI 洞察</span>
</div>
```

### 4.2 品牌色渐变

```css
/* 品牌渐变 */
.brand-gradient {
  background: linear-gradient(135deg, #3b82f6 0%, #8b5cf6 100%);
}

/* AI 功能专属渐变 */
.ai-gradient {
  background: linear-gradient(135deg, #8b5cf6 0%, #3b82f6 50%, #22c55e 100%);
}

/* 按钮悬停渐变 */
.btn-gradient:hover {
  background: linear-gradient(135deg, #60a5fa 0%, #a78bfa 100%);
}
```

**渐变应用场景：**

```html
<!-- AI 功能标识 -->
<div style="
  display: inline-flex;
  align-items: center;
  gap: 8px;
  background: linear-gradient(135deg, rgba(139, 92, 246, 0.2), rgba(59, 130, 246, 0.2));
  border: 1px solid rgba(139, 92, 246, 0.3);
  padding: 6px 12px;
  border-radius: 20px;
">
  <span style="color: #a78bfa;">✨</span>
  <span style="color: #c4b5fd; font-size: 12px;">AI 增强</span>
</div>
```

---

## 5. 语义色 (Semantic Colors)

语义色传达数据的业务含义。

### 5.1 业务语义

| 色值 | 变量名 | 语义 | 用途 |
|------|--------|------|------|
| `#22c55e` | `--color-success` | 正向/增长 | 增长指标、成功状态 |
| `#ef4444` | `--color-error` | 负向/下降 | 下降指标、错误状态 |
| `#f59e0b` | `--color-warning` | 警告/中性 | 警告、持平 |
| `#8b5cf6` | `--color-ai` | AI 相关 | AI 功能标识 |

```css
:root {
  /* 成功/正向 */
  --color-success: #22c55e;
  --color-success-light: #4ade80;
  --color-success-bg: rgba(34, 197, 94, 0.1);
  
  /* 错误/负向 */
  --color-error: #ef4444;
  --color-error-light: #f87171;
  --color-error-bg: rgba(239, 68, 68, 0.1);
  
  /* 警告/中性 */
  --color-warning: #f59e0b;
  --color-warning-light: #fbbf24;
  --color-warning-bg: rgba(245, 158, 11, 0.1);
  
  /* AI 功能 */
  --color-ai: #8b5cf6;
  --color-ai-light: #a78bfa;
  --color-ai-bg: rgba(139, 92, 246, 0.1);
}
```

### 5.2 语义色应用示例

```html
<!-- 指标变化指示器 -->
<div style="display: flex; gap: 24px;">
  <!-- 增长指标 -->
  <div style="
    background: #1e293b;
    padding: 16px;
    border-radius: 8px;
    border: 1px solid #334155;
  ">
    <div style="color: #94a3b8; font-size: 14px;">本月营收</div>
    <div style="color: #f8fafc; font-size: 24px; font-weight: 600;">¥128,560</div>
    <div style="color: #22c55e; font-size: 14px; display: flex; align-items: center; gap: 4px;">
      <span>▲</span> +12.5%
    </div>
  </div>

  <!-- 下降指标 -->
  <div style="
    background: #1e293b;
    padding: 16px;
    border-radius: 8px;
    border: 1px solid #334155;
  ">
    <div style="color: #94a3b8; font-size: 14px;">客户流失</div>
    <div style="color: #f8fafc; font-size: 24px; font-weight: 600;">23</div>
    <div style="color: #ef4444; font-size: 14px; display: flex; align-items: center; gap: 4px;">
      <span>▼</span> -8.3%
    </div>
  </div>

  <!-- 持平/警告 -->
  <div style="
    background: #1e293b;
    padding: 16px;
    border-radius: 8px;
    border: 1px solid #334155;
  ">
    <div style="color: #94a3b8; font-size: 14px;">转化率</div>
    <div style="color: #f8fafc; font-size: 24px; font-weight: 600;">3.2%</div>
    <div style="color: #f59e0b; font-size: 14px; display: flex; align-items: center; gap: 4px;">
      <span>―</span> 持平
    </div>
  </div>
</div>
```

### 5.3 状态语义

```html
<!-- 成功状态 -->
<div style="
  background: rgba(34, 197, 94, 0.1);
  border: 1px solid rgba(34, 197, 94, 0.3);
  padding: 12px 16px;
  border-radius: 8px;
  display: flex;
  align-items: center;
  gap: 8px;
">
  <span style="color: #22c55e; font-size: 16px;">✓</span>
  <span style="color: #f8fafc; font-size: 14px;">数据同步完成</span>
</div>

<!-- 错误状态 -->
<div style="
  background: rgba(239, 68, 68, 0.1);
  border: 1px solid rgba(239, 68, 68, 0.3);
  padding: 12px 16px;
  border-radius: 8px;
  display: flex;
  align-items: center;
  gap: 8px;
">
  <span style="color: #ef4444; font-size: 16px;">✕</span>
  <span style="color: #f8fafc; font-size: 14px;">连接失败，请检查网络</span>
</div>

<!-- 警告状态 -->
<div style="
  background: rgba(245, 158, 11, 0.1);
  border: 1px solid rgba(245, 158, 11, 0.3);
  padding: 12px 16px;
  border-radius: 8px;
  display: flex;
  align-items: center;
  gap: 8px;
">
  <span style="color: #f59e0b; font-size: 16px;">⚠</span>
  <span style="color: #f8fafc; font-size: 14px;">账户将于 7 天后过期</span>
</div>

<!-- AI 状态 -->
<div style="
  background: linear-gradient(135deg, rgba(139, 92, 246, 0.1), rgba(59, 130, 246, 0.1));
  border: 1px solid rgba(139, 92, 246, 0.3);
  padding: 12px 16px;
  border-radius: 8px;
  display: flex;
  align-items: center;
  gap: 8px;
">
  <span style="color: #8b5cf6; font-size: 16px;">✨</span>
  <span style="color: #f8fafc; font-size: 14px;">AI 分析完成，发现 3 个增长机会</span>
</div>
```

---

## 6. 图表色板

### 6.1 图表配色方案

```css
:root {
  /* 图表主色 */
  --chart-1: #3b82f6;  /* 蓝色 */
  --chart-2: #22c55e;  /* 绿色 */
  --chart-3: #f59e0b;  /* 橙色 */
  --chart-4: #8b5cf6;  /* 紫色 */
  --chart-5: #ef4444;  /* 红色 */
  --chart-6: #06b6d4;  /* 青色 */
  --chart-7: #ec4899;  /* 粉色 */
  --chart-8: #84cc16;  /* 亮绿 */
  
  /* 图表辅助色 */
  --chart-1-light: rgba(59, 130, 246, 0.2);
  --chart-2-light: rgba(34, 197, 94, 0.2);
  --chart-3-light: rgba(245, 158, 11, 0.2);
  --chart-4-light: rgba(139, 92, 246, 0.2);
}
```

### 6.2 图表色应用

```javascript
// 折线图配色
const lineChartColors = {
  series: ['#3b82f6', '#22c55e', '#f59e0b', '#8b5cf6'],
  fill: 'rgba(59, 130, 246, 0.1)',
  grid: '#334155',
  axis: '#64748b',
};

// 柱状图配色
const barChartColors = {
  primary: '#3b82f6',
  secondary: '#8b5cf6',
  positive: '#22c55e',
  negative: '#ef4444',
};

// 饼图配色
const pieChartColors = [
  '#3b82f6', // 蓝色
  '#22c55e', // 绿色
  '#f59e0b', // 橙色
  '#8b5cf6', // 紫色
  '#ef4444', // 红色
  '#06b6d4', // 青色
];
```

---

## 7. 色彩系统代码

### 7.1 Tailwind CSS 配置

```javascript
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      colors: {
        // 主色
        slate: {
          900: '#0f172a',
          800: '#1e293b',
          700: '#334155',
          600: '#475569',
        },
        // 品牌色
        brand: {
          DEFAULT: '#3b82f6',
          hover: '#60a5fa',
          active: '#2563eb',
        },
        // 语义色
        success: '#22c55e',
        warning: '#f59e0b',
        error: '#ef4444',
        ai: '#8b5cf6',
      },
    },
  },
};
```

### 7.2 CSS 变量完整定义

```css
:root {
  /* ========== 背景色 ========== */
  --color-bg-base: #0f172a;
  --color-bg-surface: #1e293b;
  --color-bg-elevated: #334155;
  --color-bg-overlay: rgba(15, 23, 42, 0.8);
  --color-bg-backdrop: rgba(15, 23, 42, 0.6);
  
  /* ========== 边框色 ========== */
  --color-border-default: #334155;
  --color-border-strong: #475569;
  --color-border-subtle: #1e293b;
  
  /* ========== 文字色 ========== */
  --color-text-primary: #f8fafc;
  --color-text-secondary: #e2e8f0;
  --color-text-muted: #94a3b8;
  --color-text-placeholder: #64748b;
  
  /* ========== 品牌色 ========== */
  --color-accent: #3b82f6;
  --color-accent-hover: #60a5fa;
  --color-accent-active: #2563eb;
  --color-accent-disabled: #1d4ed8;
  
  /* ========== 语义色 ========== */
  --color-success: #22c55e;
  --color-success-light: #4ade80;
  --color-success-bg: rgba(34, 197, 94, 0.1);
  
  --color-error: #ef4444;
  --color-error-light: #f87171;
  --color-error-bg: rgba(239, 68, 68, 0.1);
  
  --color-warning: #f59e0b;
  --color-warning-light: #fbbf24;
  --color-warning-bg: rgba(245, 158, 11, 0.1);
  
  --color-ai: #8b5cf6;
  --color-ai-light: #a78bfa;
  --color-ai-bg: rgba(139, 92, 246, 0.1);
  
  /* ========== 图表色 ========== */
  --chart-1: #3b82f6;
  --chart-2: #22c55e;
  --chart-3: #f59e0b;
  --chart-4: #8b5cf6;
  --chart-5: #ef4444;
  --chart-6: #06b6d4;
  --chart-7: #ec4899;
  --chart-8: #84cc16;
}
```

---

## 8. 附录

### 8.1 色彩对比度参考表

| 文字色 | 背景色 | 对比度 | WCAG 等级 |
|--------|--------|--------|-----------|
| `#f8fafc` | `#0f172a` | 15.8:1 | AAA |
| `#f8fafc` | `#1e293b` | 14.5:1 | AAA |
| `#e2e8f0` | `#1e293b` | 10.5:1 | AAA |
| `#94a3b8` | `#1e293b` | 5.9:1 | AA |
| `#64748b` | `#1e293b` | 4.7:1 | AA |
| `#3b82f6` | `#0f172a` | 7.2:1 | AA |

### 8.2 版本历史

| 版本 | 日期 | 更新内容 |
|------|------|----------|
| 1.0.0 | 2026-04-07 | 初始版本发布 |
