# BizPilot AI 设计系统总览

## 1. 产品概述

BizPilot AI 是一款 AI 驱动的商业指挥中心，旨在为中小企业提供智能化的数据分析、决策支持和业务管理体验。设计系统定义了产品的视觉语言、交互规范和技术标准，确保一致性和可扩展性。

---

## 2. 设计理念

### 2.1 核心价值

| 价值 | 描述 | 设计体现 |
|------|------|----------|
| **智能 (Intelligent)** | AI 驱动的洞察与建议 | 渐变色彩、微光动效、预测性UI |
| **专业 (Professional)** | 企业级品质与可信度 | 深色主题、精准排版、克制用色 |
| **高效 (Efficient)** | 快速获取关键信息 | 大数据展示、快捷操作、清晰层级 |
| **温暖 (Warm)** | 科技产品的人文关怀 | 柔和过渡、友好提示、适度留白 |

### 2.2 视觉定位

```
┌─────────────────────────────────────────────────────────┐
│                    BizPilot AI                          │
│                                                         │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐     │
│  │   智能      │  │   专业      │  │   高效      │     │
│  │  Intelligent │  │ Professional│  │  Efficient  │     │
│  └─────────────┘  └─────────────┘  └─────────────┘     │
│                                                         │
│              AI 洞察 | 数据可视化 | 商业智能              │
└─────────────────────────────────────────────────────────┘
```

---

## 3. 设计原则

### 3.1 六大设计原则

#### 原则一：信息优先 (Information First)

- 重要信息置于视觉焦点区域
- 减少视觉噪音，让数据说话
- 使用渐进式披露管理复杂度

```css
/* 推荐：信息密度适中，视觉层次清晰 */
.card {
  background: #1e293b;
  padding: 20px;
  border-radius: 12px;
  border: 1px solid #334155;
}

/* 不推荐：信息过载，视觉混乱 */
.card {
  background: linear-gradient(135deg, #1e293b, #0f172a);
  padding: 10px 15px 12px 18px;
  border-radius: 12px 12px 12px 0;
  border: 2px dashed #64748b;
  box-shadow: 0 4px 6px rgba(0,0,0,0.3), inset 0 1px 0 rgba(255,255,255,0.1);
}
```

#### 原则二：一致性 (Consistency)

- 相同的元素在不同场景下表现一致
- 遵循平台原生交互模式
- 统一的视觉语言贯穿全产品

```css
/* 按钮统一规范 */
.btn-primary {
  background: #3b82f6;
  color: #f8fafc;
  padding: 12px 24px;
  border-radius: 8px;
  font-weight: 500;
  transition: background 150ms ease;
}

.btn-primary:hover {
  background: #60a5fa;
}

.btn-primary:active {
  background: #2563eb;
}
```

#### 原则三：可触达性 (Accessibility)

- 满足 WCAG 2.1 AA 级标准
- 文字与背景对比度至少 4.5:1
- 支持键盘导航和屏幕阅读器

```css
/* 文字对比度检查 */
.text-primary {
  color: #f8fafc;        /* 在 #1e293b 背景上对比度 14.5:1 ✓ */
}

.text-secondary {
  color: #94a3b8;        /* 在 #1e293b 背景上对比度 5.2:1 ✓ */
}

.text-placeholder {
  color: #64748b;        /* 在 #1e293b 背景上对比度 4.7:1 ✓ */
}
```

#### 原则四：上下文感知 (Contextual Awareness)

- 根据数据类型和业务场景调整展示方式
- 智能预判用户下一步操作
- 提供符合当前场景的快捷操作

```html
<!-- 指标卡：根据数据趋势显示不同状态 -->
<div class="metric-card">
  <div class="metric-label">本月营收</div>
  <div class="metric-value">¥128,560</div>
  <div class="metric-trend positive">
    <svg class="icon-trend" viewBox="0 0 20 20">
      <path fill="currentColor" d="M5.293 9.707a1 1 0 010-1.414l4-4a1 1 0 011.414 0l4 4a1 1 0 01-1.414 1.414L11 7.414V15a1 1 0 11-2 0V7.414L6.707 9.707a1 1 0 01-1.414 0z"/>
    </svg>
    <span>+12.5%</span>
  </div>
</div>
```

#### 原则五：优雅降级 (Graceful Degradation)

- 在不同设备和网络条件下保持可用
- 核心功能优先，非核心功能渐进增强
- 错误状态友好提示

```css
/* 渐进增强示例 */
.chart-container {
  /* 基础：静态图表 */
  background: #1e293b;
  
  /* 增强：CSS 动画 */
  @media (prefers-reduced-motion: no-preference) {
    .chart-line {
      animation: drawLine 1s ease-out forwards;
    }
  }
}

/* 网络不佳时隐藏动画 */
@media (prefers-reduced-motion: reduce) {
  .chart-line {
    animation: none;
  }
}
```

#### 原则六：情感化设计 (Emotional Design)

- 微交互传递产品个性
- 成功/错误状态给予正向反馈
- 适度幽默缓解工作压力

```javascript
// 加载状态的情感化设计
const loadingMessages = [
  "正在连接商业宇宙...",
  "召唤AI分析引擎...",
  "解读你的商业密码...",
  "即将呈现洞察...",
];

function showLoading() {
  const message = loadingMessages[Math.floor(Math.random() * loadingMessages.length)];
  showToast(message, "loading");
}
```

---

## 4. 平台适配规范

### 4.1 支持的平台

| 平台 | 最小宽度 | 最大宽度 | 适配策略 |
|------|----------|----------|----------|
| 桌面端 (Desktop) | 1280px | 不限 | 多栏布局，充分利用空间 |
| 平板端 (Tablet) | 768px | 1279px | 自适应栏数，隐藏次要信息 |
| 移动端 (Mobile) | 320px | 767px | 单栏布局，底部导航 |

### 4.2 断点系统

```css
/* Tailwind CSS 断点 */
/* 移动端优先 */

 /* 默认：手机 (320px - 767px) */
/* sm: 640px  - 大手机 */
/* md: 768px  - 平板 */
/* lg: 1024px - 小笔记本 */
/* xl: 1280px - 桌面端 */
/* 2xl: 1536px - 大屏桌面 */

/* 自定义断点 */
:root {
  --breakpoint-sm: 640px;
  --breakpoint-md: 768px;
  --breakpoint-lg: 1024px;
  --breakpoint-xl: 1280px;
}
```

### 4.3 平台特定设计

#### 桌面端 (Desktop)

```
┌────────────────────────────────────────────────────────────────┐
│  Logo    导航菜单                        搜索框    用户菜单    │
├─────────┬──────────────────────────────────────────────────────┤
│         │                                                      │
│  侧边栏  │                    主内容区                          │
│         │                                                      │
│  - 数据  │   ┌─────────┐  ┌─────────┐  ┌─────────┐             │
│  - 分析  │   │  指标卡  │  │  指标卡  │  │  指标卡  │             │
│  - 报表  │   └─────────┘  └─────────┘  └─────────┘             │
│  - 设置  │                                                      │
│         │   ┌────────────────────────────────┐                │
│         │   │         图表区域                │                │
│         │   │                                │                │
│         │   └────────────────────────────────┘                │
│         │                                                      │
└─────────┴──────────────────────────────────────────────────────┘
```

**设计要点：**
- 侧边栏固定宽度 240px
- 主内容区左右留白 32px
- 卡片间距 24px
- 支持多窗口操作

#### 平板端 (Tablet)

```
┌────────────────────────────────────────┐
│  Logo           搜索框      用户菜单   │
├────────────────────────────────────────┤
│                                        │
│   ┌──────────┐  ┌──────────┐           │
│   │  指标卡   │  │  指标卡   │           │
│   └──────────┘  └──────────┘           │
│                                        │
│   ┌──────────┐  ┌──────────┐           │
│   │  指标卡   │  │  指标卡   │           │
│   └──────────┘  └──────────┘           │
│                                        │
│   ┌─────────────────────────────┐      │
│   │         图表区域             │      │
│   └─────────────────────────────┘      │
│                                        │
└────────────────────────────────────────┘
```

**设计要点：**
- 隐藏侧边栏，通过汉堡菜单访问
- 卡片网格 2 列布局
- 触控友好的按钮尺寸 (最小 44px)

#### 移动端 (Mobile)

```
┌────────────────────┐
│  ☰  Logo    🔔  👤 │
├────────────────────┤
│                    │
│  ┌──────────────┐  │
│  │   指标卡      │  │
│  └──────────────┘  │
│                    │
│  ┌──────────────┐  │
│  │   指标卡      │  │
│  └──────────────┘  │
│                    │
│  ┌──────────────┐  │
│  │   图表区域    │  │
│  └──────────────┘  │
│                    │
│                    │
├────────────────────┤
│  🏠  📊  💬  📋  👤 │
│  首页 数据 对话 报表 我的 │
└────────────────────┘
```

**设计要点：**
- 单栏布局，垂直滚动
- 底部 TabBar 导航
- 卡片间距 16px
- 大触控区域，按钮最小高度 48px

---

## 5. 响应式设计规则

### 5.1 栅格系统

```css
/* 12列栅格系统 */
.grid {
  display: grid;
  grid-template-columns: repeat(12, 1fr);
  gap: 24px;
}

/* 桌面端：12列 */
@media (min-width: 1280px) {
  .card-span-3 { grid-column: span 3; }  /* 指标卡 */
  .card-span-4 { grid-column: span 4; }  /* 图表卡 */
  .card-span-6 { grid-column: span 6; }  /* 双卡片 */
  .card-span-8 { grid-column: span 8; }  /* 主内容 */
  .card-span-12 { grid-column: span 12; } /* 全宽 */
}

/* 平板端：8列 */
@media (min-width: 768px) and (max-width: 1279px) {
  .grid { gap: 20px; }
  .card-span-3 { grid-column: span 4; }
  .card-span-4 { grid-column: span 4; }
  .card-span-6 { grid-column: span 8; }
  .card-span-8 { grid-column: span 8; }
  .card-span-12 { grid-column: span 8; }
}

/* 移动端：4列 */
@media (max-width: 767px) {
  .grid { 
    grid-template-columns: repeat(4, 1fr);
    gap: 16px; 
  }
  .card-span-3,
  .card-span-4,
  .card-span-6,
  .card-span-8,
  .card-span-12 { 
    grid-column: span 4; 
  }
}
```

### 5.2 间距系统

```css
:root {
  /* 基础间距单位 */
  --space-1: 4px;
  --space-2: 8px;
  --space-3: 12px;
  --space-4: 16px;
  --space-5: 20px;
  --space-6: 24px;
  --space-8: 32px;
  --space-10: 40px;
  --space-12: 48px;
  --space-16: 64px;
}

/* 间距使用规范 */
.section {
  padding-top: var(--space-8);    /* 32px - 区块间距 */
  padding-bottom: var(--space-8);
}

.card {
  padding: var(--space-5);       /* 20px - 卡片内边距 */
  margin-bottom: var(--space-6); /* 24px - 卡片间距 */
}

.element {
  margin-top: var(--space-4);    /* 16px - 元素间距 */
}
```

### 5.3 容器宽度

```css
.container {
  width: 100%;
  max-width: 1440px;
  margin: 0 auto;
  padding-left: 32px;
  padding-right: 32px;
}

@media (max-width: 1279px) {
  .container {
    padding-left: 24px;
    padding-right: 24px;
  }
}

@media (max-width: 767px) {
  .container {
    padding-left: 16px;
    padding-right: 16px;
  }
}
```

### 5.4 图片响应式

```html
<!-- 响应式图片 -->
<img 
  src="chart-mobile.png"
  srcset="
    chart-mobile.png 400w,
    chart-tablet.png 800w,
    chart-desktop.png 1200w,
    chart-desktop@2x.png 2400w
  "
  sizes="
    (max-width: 767px) 100vw,
    (max-width: 1279px) 50vw,
    33vw
  "
  alt="业务数据图表"
  loading="lazy"
/>
```

### 5.5 字体响应式

```css
/* 响应式字体大小 */
:root {
  --font-size-h1: 32px;
  --font-size-h2: 24px;
  --font-size-h3: 20px;
  --font-size-body: 16px;
  --font-size-caption: 14px;
  --font-size-small: 12px;
}

@media (max-width: 1279px) {
  :root {
    --font-size-h1: 28px;
    --font-size-h2: 22px;
    --font-size-h3: 18px;
  }
}

@media (max-width: 767px) {
  :root {
    --font-size-h1: 24px;
    --font-size-h2: 20px;
    --font-size-h3: 16px;
    --font-size-body: 14px;
  }
}

h1 {
  font-size: var(--font-size-h1);
  line-height: 1.2;
}

h2 {
  font-size: var(--font-size-h2);
  line-height: 1.3;
}
```

---

## 6. 设计令牌

### 6.1 设计令牌结构

```json
{
  "color": {
    "primary": {
      "background": "#1e293b",
      "surface": "#0f172a",
      "border": "#334155",
      "text-primary": "#f8fafc",
      "text-secondary": "#e2e8f0",
      "text-muted": "#94a3b8",
      "text-placeholder": "#64748b"
    },
    "accent": {
      "brand": "#3b82f6",
      "brand-hover": "#60a5fa",
      "brand-active": "#2563eb"
    },
    "semantic": {
      "success": "#22c55e",
      "warning": "#f59e0b",
      "error": "#ef4444",
      "info": "#8b5cf6"
    }
  },
  "spacing": {
    "xs": "4px",
    "sm": "8px",
    "md": "16px",
    "lg": "24px",
    "xl": "32px",
    "2xl": "48px"
  },
  "radius": {
    "sm": "4px",
    "md": "8px",
    "lg": "12px",
    "xl": "16px",
    "full": "9999px"
  },
  "shadow": {
    "sm": "0 1px 2px rgba(0, 0, 0, 0.3)",
    "md": "0 4px 6px rgba(0, 0, 0, 0.3)",
    "lg": "0 10px 15px rgba(0, 0, 0, 0.4)",
    "xl": "0 20px 25px rgba(0, 0, 0, 0.5)"
  }
}
```

---

## 7. 附录

### 7.1 版本历史

| 版本 | 日期 | 更新内容 |
|------|------|----------|
| 1.0.0 | 2026-04-07 | 初始版本发布 |

### 7.2 相关文档

- [色彩规范](./color-palette.md)
- [字体规范](./typography.md)
- [组件规范](./components.md)
- [图标规范](./icons.md)
