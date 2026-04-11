# BizPilot AI 字体规范

## 1. 字体系统概述

BizPilot AI 采用简洁、高效的字体系统，确保在各种设备和屏幕尺寸上都能呈现清晰、专业、可读的文字内容。

### 1.1 字体设计目标

- **可读性**：在深色背景下保持高对比度
- **专业性**：传达商业软件的严谨感
- **一致性**：全平台字体表现统一
- **性能**：字体加载优化，减少渲染延迟

---

## 2. 字体家族

### 2.1 主字体栈

```css
:root {
  /* 主字体：SF Pro Display - Apple 平台 */
  /* 回退字体：-apple-system - iOS/macOS 系统字体 */
  /* 通用回退：Roboto - Android/其他平台 */
  
  --font-family-sans: 
    'SF Pro Display',
    -apple-system,
    BlinkMacSystemFont,
    'Roboto',
    'Helvetica Neue',
    Arial,
    sans-serif;
}
```

### 2.2 中文字体

```css
:root {
  /* 中文字体栈 */
  --font-family-cn: 
    'PingFang SC',
    'Microsoft YaHei',
    'Hiragino Sans GB',
    'WenQuanYi Micro Hei',
    sans-serif;
  
  /* 数字字体 - 用于数据展示 */
  --font-family-numeric: 
    'SF Pro Display',
    'Roboto Mono',
    'JetBrains Mono',
    monospace;
}
```

### 2.3 字体使用规范

| 字体类型 | 使用场景 | 权重范围 |
|----------|----------|----------|
| SF Pro Display | 标题、重要数字 | 500-700 |
| PingFang SC | 中文正文 | 400-600 |
| Roboto | 数字、数据展示 | 400-500 |
| SF Mono | 代码、技术术语 | 400 |

### 2.4 字体加载

```html
<!-- Google Fonts 预连接 -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<!-- 加载 Roboto 字体 -->
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">

<!-- 加载 Roboto Mono (数字/代码) -->
<link href="https://fonts.googleapis.com/css2?family=Roboto+Mono:wght@400;500&display=swap" rel="stylesheet">
```

---

## 3. 字号系统

### 3.1 基础字号

| 级别 | 变量名 | 桌面端 | 平板端 | 移动端 | 用途 |
|------|--------|--------|--------|--------|------|
| H1 | `--font-size-h1` | 32px | 28px | 24px | 页面主标题 |
| H2 | `--font-size-h2` | 24px | 22px | 20px | 区块标题 |
| H3 | `--font-size-h3` | 20px | 18px | 16px | 卡片标题 |
| H4 | `--font-size-h4` | 18px | 16px | 16px | 小标题 |
| Body | `--font-size-body` | 16px | 16px | 14px | 正文内容 |
| Caption | `--font-size-caption` | 14px | 14px | 12px | 辅助说明 |
| Small | `--font-size-small` | 12px | 12px | 12px | 标签、徽章 |

### 3.2 字号代码定义

```css
:root {
  /* 基础字号 */
  --font-size-h1: 32px;
  --font-size-h2: 24px;
  --font-size-h3: 20px;
  --font-size-h4: 18px;
  --font-size-body: 16px;
  --font-size-caption: 14px;
  --font-size-small: 12px;
  
  /* 数字专属字号 */
  --font-size-metric: 40px;  /* 指标卡主数字 */
  --font-size-metric-lg: 56px; /* 大数据展示 */
}

/* 平板端响应式 */
@media (max-width: 1279px) {
  :root {
    --font-size-h1: 28px;
    --font-size-h2: 22px;
    --font-size-h3: 18px;
  }
}

/* 移动端响应式 */
@media (max-width: 767px) {
  :root {
    --font-size-h1: 24px;
    --font-size-h2: 20px;
    --font-size-h3: 16px;
    --font-size-body: 14px;
    --font-size-caption: 12px;
  }
}
```

### 3.3 字号使用示例

```html
<!-- H1 - 页面主标题 -->
<h1 style="
  font-size: 32px;
  font-weight: 700;
  color: #f8fafc;
  margin: 0 0 8px 0;
">
  数据概览
</h1>

<!-- H2 - 区块标题 -->
<h2 style="
  font-size: 24px;
  font-weight: 600;
  color: #f8fafc;
  margin: 0 0 16px 0;
">
  销售分析
</h2>

<!-- H3 - 卡片标题 -->
<h3 style="
  font-size: 20px;
  font-weight: 600;
  color: #f8fafc;
  margin: 0 0 12px 0;
">
  本月业绩
</h3>

<!-- Body - 正文内容 -->
<p style="
  font-size: 16px;
  font-weight: 400;
  color: #e2e8f0;
  line-height: 1.6;
  margin: 0;
">
  通过 AI 分析您的销售数据，我们发现了 3 个潜在的增长机会。
</p>

<!-- Caption - 辅助说明 -->
<p style="
  font-size: 14px;
  font-weight: 400;
  color: #94a3b8;
  margin: 8px 0 0 0;
">
  数据更新于 2026年4月7日 21:00
</p>

<!-- Small - 标签/徽章 -->
<span style="
  font-size: 12px;
  font-weight: 500;
  color: #f8fafc;
  background: #3b82f6;
  padding: 4px 8px;
  border-radius: 4px;
">
  AI 分析
</span>
```

---

## 4. 行高规范

### 4.1 行高系统

| 级别 | 变量名 | 行高值 | 行高比例 | 适用场景 |
|------|--------|--------|----------|----------|
| 紧凑 | `--line-height-tight` | 20px | 1.2 | 标题、标签 |
| 正常 | `--line-height-normal` | 24px | 1.5 | 正文、说明 |
| 宽松 | `--line-height-relaxed` | 28px | 1.75 | 长文本、列表 |
| 宽松+ | `--line-height-loose` | 32px | 2.0 | 诗歌、引用 |

### 4.2 行高代码定义

```css
:root {
  /* 行高变量 */
  --line-height-tight: 1.2;
  --line-height-normal: 1.5;
  --line-height-relaxed: 1.75;
  --line-height-loose: 2.0;
  
  /* 基于字号的行高 */
  --line-height-h1: 1.2;
  --line-height-h2: 1.3;
  --line-height-h3: 1.4;
  --line-height-body: 1.6;
  --line-height-caption: 1.5;
}
```

### 4.3 行高使用示例

```html
<!-- 紧凑行高 - 标题 -->
<h1 style="
  font-size: 32px;
  line-height: 1.2;
  font-weight: 700;
">
  月度销售报告
</h1>

<!-- 正常行高 - 正文 -->
<p style="
  font-size: 16px;
  line-height: 1.6;
  color: #e2e8f0;
">
  本月销售额达到 128,560 元，同比增长 12.5%。
  AI 分析显示，核心客户群体的购买频次有所提升。
</p>

<!-- 宽松行高 - 长文本 -->
<div style="
  font-size: 14px;
  line-height: 1.75;
  color: #94a3b8;
">
  <p>使用说明：</p>
  <p>1. 首先登录系统...</p>
  <p>2. 然后选择分析维度...</p>
  <p>3. 最后点击生成报告...</p>
</div>
```

---

## 5. 字重规范

### 5.1 字重系统

| 字重 | 变量名 | 数值 | 适用场景 |
|------|--------|------|----------|
| Regular | `--font-weight-regular` | 400 | 正文、说明 |
| Medium | `--font-weight-medium` | 500 | 标题、按钮 |
| Semibold | `--font-weight-semibold` | 600 | 强调标题 |
| Bold | `--font-weight-bold` | 700 | 重要数字、主标题 |

### 5.2 字重代码定义

```css
:root {
  --font-weight-regular: 400;
  --font-weight-medium: 500;
  --font-weight-semibold: 600;
  --font-weight-bold: 700;
}
```

### 5.3 字重使用规范

```css
/* 标题层级 */
h1, .h1 { font-weight: 700; }  /* 主标题 - 粗体 */
h2, .h2 { font-weight: 600; }  /* 区块标题 - 半粗体 */
h3, .h3 { font-weight: 600; }  /* 卡片标题 - 半粗体 */
h4, .h4 { font-weight: 500; }  /* 小标题 - 中等 */

/* 正文 */
body, p { font-weight: 400; }  /* 正文 - 常规 */

/* 按钮 */
.btn { font-weight: 500; }     /* 按钮 - 中等 */

/* 数字 */
.metric-value { font-weight: 700; } /* 重要数字 - 粗体 */
.metric-trend { font-weight: 500; } /* 趋势数字 - 中等 */
```

### 5.4 字重使用示例

```html
<!-- 700 - 主标题 -->
<h1 style="font-size: 32px; font-weight: 700; color: #f8fafc;">
  数据概览
</h1>

<!-- 600 - 区块标题 -->
<h2 style="font-size: 24px; font-weight: 600; color: #f8fafc;">
  销售趋势
</h2>

<!-- 500 - 按钮文字 -->
<button style="font-size: 16px; font-weight: 500; color: #f8fafc;">
  查看详情
</button>

<!-- 400 - 正文 -->
<p style="font-size: 16px; font-weight: 400; color: #e2e8f0;">
  本月业绩表现良好，环比增长显著。
</p>

<!-- 700 - 重要数字 -->
<div style="font-size: 40px; font-weight: 700; color: #f8fafc;">
  ¥128,560
</div>
```

---

## 6. 数字字体

### 6.1 数字字体规范

对于数据展示，使用等宽数字确保对齐和易读性。

```css
:root {
  /* 数字字体 */
  --font-family-numeric: 
    'SF Pro Display',
    'Roboto Mono',
    'JetBrains Mono',
    'Consolas',
    monospace;
}

/* 数字样式类 */
.numeric {
  font-family: var(--font-family-numeric);
  font-variant-numeric: tabular-nums; /* 等宽数字 */
}
```

### 6.2 数字展示规范

| 类型 | 示例 | 字重 | 字体 | 说明 |
|------|------|------|------|------|
| 金额 | ¥128,560 | 700 | Numeric | 货币符号 + 千分位分隔 |
| 百分比 | +12.5% | 500 | Numeric | 带符号 + 小数位 |
| 排名 | No.1 | 600 | Numeric | 带前缀 |
| 日期 | 2026-04-07 | 400 | Numeric | 标准格式 |
| 时间 | 21:30:45 | 400 | Numeric | 24小时制 |

### 6.3 数字使用示例

```html
<!-- 金额展示 -->
<div style="font-family: var(--font-family-numeric);">
  <span style="font-size: 14px; color: #94a3b8;">本月营收</span>
  <div style="font-size: 40px; font-weight: 700; color: #f8fafc; font-variant-numeric: tabular-nums;">
    ¥128,560
  </div>
</div>

<!-- 百分比变化 -->
<span style="
  font-family: var(--font-family-numeric);
  font-size: 14px;
  font-weight: 500;
  color: #22c55e;
  font-variant-numeric: tabular-nums;
">
  +12.5%
</span>

<!-- 排名展示 -->
<span style="
  font-family: var(--font-family-numeric);
  font-size: 16px;
  font-weight: 600;
  color: #f59e0b;
">
  #1
</span>

<!-- 日期时间 -->
<span style="
  font-family: var(--font-family-numeric);
  font-size: 12px;
  color: #64748b;
  font-variant-numeric: tabular-nums;
">
  2026-04-07 21:30
</span>
```

---

## 7. 文字样式组合

### 7.1 常用文字样式

```css
/* 标题样式 */
.text-h1 {
  font-size: var(--font-size-h1);
  font-weight: 700;
  line-height: var(--line-height-tight);
  color: var(--color-text-primary);
}

.text-h2 {
  font-size: var(--font-size-h2);
  font-weight: 600;
  line-height: var(--line-height-tight);
  color: var(--color-text-primary);
}

.text-h3 {
  font-size: var(--font-size-h3);
  font-weight: 600;
  line-height: 1.4;
  color: var(--color-text-primary);
}

/* 正文样式 */
.text-body {
  font-size: var(--font-size-body);
  font-weight: 400;
  line-height: var(--line-height-body);
  color: var(--color-text-secondary);
}

.text-caption {
  font-size: var(--font-size-caption);
  font-weight: 400;
  line-height: 1.5;
  color: var(--color-text-muted);
}

.text-small {
  font-size: var(--font-size-small);
  font-weight: 500;
  line-height: 1.5;
  color: var(--color-text-muted);
}

/* 强调样式 */
.text-accent {
  color: var(--color-accent);
}

.text-success {
  color: var(--color-success);
}

.text-error {
  color: var(--color-error);
}

.text-ai {
  color: var(--color-ai);
}
```

### 7.2 Tailwind CSS 扩展

```javascript
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      fontSize: {
        'h1': ['32px', { lineHeight: '1.2', fontWeight: '700' }],
        'h2': ['24px', { lineHeight: '1.3', fontWeight: '600' }],
        'h3': ['20px', { lineHeight: '1.4', fontWeight: '600' }],
        'body': ['16px', { lineHeight: '1.6', fontWeight: '400' }],
        'caption': ['14px', { lineHeight: '1.5', fontWeight: '400' }],
        'small': ['12px', { lineHeight: '1.5', fontWeight: '500' }],
        'metric': ['40px', { lineHeight: '1.2', fontWeight: '700' }],
      },
      fontFamily: {
        'sans': ['SF Pro Display', '-apple-system', 'Roboto', 'sans-serif'],
        'numeric': ['SF Pro Display', 'Roboto Mono', 'monospace'],
      },
      fontWeight: {
        'regular': '400',
        'medium': '500',
        'semibold': '600',
        'bold': '700',
      },
    },
  },
}
```

---

## 8. 排版规范

### 8.1 段落间距

```css
/* 段落间距 */
.paragraph {
  margin-bottom: 16px;  /* 默认段落间距 */
}

.paragraph:last-child {
  margin-bottom: 0;      /* 最后一个段落无间距 */
}

/* 区块间距 */
.section {
  margin-bottom: 32px;  /* 区块之间间距 */
}

/* 列表间距 */
.list-item {
  margin-bottom: 8px;    /* 列表项间距 */
}

.list-item:last-child {
  margin-bottom: 0;
}
```

### 8.2 标题与内容间距

```css
/* 标题下方间距 */
h1, .h1 { margin-bottom: 8px; }
h2, .h2 { margin-bottom: 12px; }
h3, .h3 { margin-bottom: 8px; }
h4, .h4 { margin-bottom: 8px; }

/* 标题与段落的组合 */
.title-group {
  margin-bottom: 16px;
}

.title-group h2 {
  margin-bottom: 4px;
}

.title-group p {
  margin-bottom: 0;
  color: var(--color-text-muted);
}
```

### 8.3 对齐规范

| 对齐方式 | 类名 | 使用场景 |
|----------|------|----------|
| 左对齐 | `text-left` | 正文、列表（默认） |
| 居中 | `text-center` | 标题、空状态 |
| 右对齐 | `text-right` | 表格数据、金额 |

```css
/* 对齐工具类 */
.text-left { text-align: left; }
.text-center { text-align: center; }
.text-right { text-align: right; }

/* 数字右对齐 */
.numeric-align {
  text-align: right;
  font-variant-numeric: tabular-nums;
}
```

---

## 9. 无障碍字体

### 9.1 无障碍规范

```css
/* 确保字体大小不小于 12px */
* {
  min-font-size: 12px;
}

/* 支持用户缩放 */
body {
  -webkit-text-size-adjust: 100%;
  text-size-adjust: 100%;
}

/* 避免使用 letter-spacing 过大 */
.heading {
  letter-spacing: -0.02em; /* 收紧标题字间距 */
}

.body-text {
  letter-spacing: 0;
}
```

### 9.2 减少动效模式支持

```css
@media (prefers-reduced-motion: reduce) {
  * {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}
```

---

## 10. 字体性能优化

### 10.1 字体加载策略

```html
<!-- 使用 font-display 优化加载 -->
<style>
  @font-face {
    font-family: 'SF Pro Display';
    font-display: swap; /* 加载期间使用系统字体 */
    /* ... */
  }
</style>
```

### 10.2 字体子集化

```html
<!-- 只加载需要的字符集 -->
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&subset=latin,latin-ext,cyrillic&display=swap" rel="stylesheet">

<!-- 中文使用系统字体或预加载关键字体 -->
```

---

## 11. 附录

### 11.1 字体速查表

| 元素 | 字号 | 字重 | 行高 | 颜色 |
|------|------|------|------|------|
| H1 | 32px | 700 | 1.2 | #f8fafc |
| H2 | 24px | 600 | 1.3 | #f8fafc |
| H3 | 20px | 600 | 1.4 | #f8fafc |
| H4 | 18px | 500 | 1.4 | #f8fafc |
| Body | 16px | 400 | 1.6 | #e2e8f0 |
| Caption | 14px | 400 | 1.5 | #94a3b8 |
| Small | 12px | 500 | 1.5 | #94a3b8 |
| Metric | 40px | 700 | 1.2 | #f8fafc |

### 11.2 版本历史

| 版本 | 日期 | 更新内容 |
|------|------|----------|
| 1.0.0 | 2026-04-07 | 初始版本发布 |
