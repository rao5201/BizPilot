# BizPilot AI 图标规范

## 1. 图标系统概述

图标是 UI 设计中不可或缺的视觉元素，BizPilot AI 使用统一的图标系统确保产品的一致性和专业性。

### 1.1 图标设计目标

- **清晰性**：在小尺寸下依然清晰可辨
- **一致性**：统一的视觉风格和尺寸
- **可访问性**：支持屏幕阅读器和键盘导航
- **性能**：优化图标文件大小

---

## 2. 图标库

### 2.1 主要图标库

| 图标库 | 用途 | 权重 |
|--------|------|------|
| FontAwesome 6 Free | 通用 UI 图标 | 主要 |
| Material Icons | Material Design 图标 | 补充 |
| 自定义 SVG | 品牌专属图标 | 定制 |

### 2.2 图标库引入

```html
<!-- FontAwesome 6 -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<!-- Material Icons -->
<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
```

### 2.3 图标库使用

```html
<!-- FontAwesome 图标 -->
<i class="fa-solid fa-chart-line"></i>
<i class="fa-regular fa-chart-bar"></i>

<!-- Material Icons -->
<span class="material-icons">dashboard</span>
<span class="material-icons-outlined">analytics</span>
```

---

## 3. 图标尺寸规范

### 3.1 尺寸系统

| 尺寸 | 变量名 | 像素值 | 用途 |
|------|--------|--------|------|
| 超小 | `--icon-xs` | 12px | 徽章内、标签旁 |
| 小 | `--icon-sm` | 16px | 按钮内、列表项 |
| 中 | `--icon-md` | 20px | 默认尺寸 |
| 大 | `--icon-lg` | 24px | 卡片内、导航 |
| 超大 | `--icon-xl` | 32px | 空状态、Hero 区域 |

### 3.2 尺寸代码定义

```css
:root {
  --icon-xs: 12px;
  --icon-sm: 16px;
  --icon-md: 20px;
  --icon-lg: 24px;
  --icon-xl: 32px;
}

/* SVG 图标尺寸 */
.icon {
  width: var(--icon-md);
  height: var(--icon-md);
  flex-shrink: 0;
}

.icon-xs { width: var(--icon-xs); height: var(--icon-xs); }
.icon-sm { width: var(--icon-sm); height: var(--icon-sm); }
.icon-md { width: var(--icon-md); height: var(--icon-md); }
.icon-lg { width: var(--icon-lg); height: var(--icon-lg); }
.icon-xl { width: var(--icon-xl); height: var(--icon-xl); }
```

### 3.3 尺寸使用示例

```html
<!-- 12px - 徽章内 -->
<span style="position: relative;">
  <i class="fa-regular fa-bell icon icon-xs"></i>
  <span style="
    position: absolute;
    top: -4px;
    right: -4px;
    width: 8px;
    height: 8px;
    background: #ef4444;
    border-radius: 50%;
  "></span>
</span>

<!-- 16px - 按钮内 -->
<button class="btn btn-primary">
  <i class="fa-solid fa-plus icon-sm"></i>
  新建
</button>

<!-- 20px - 默认 -->
<div class="sidebar-item">
  <i class="fa-solid fa-chart-pie icon"></i>
  <span>数据分析</span>
</div>

<!-- 24px - 导航/卡片 -->
<div class="metric-card-icon">
  <i class="fa-solid fa-chart-line icon-lg"></i>
</div>

<!-- 32px - 空状态 -->
<div class="empty-state">
  <i class="fa-solid fa-inbox icon-xl"></i>
</div>
```

---

## 4. 图标颜色规范

### 4.1 颜色系统

| 颜色 | 色值 | 用途 |
|------|------|------|
| 主色 | `#f8fafc` | 主要图标 |
| 次要 | `#94a3b8` | 次要图标 |
| 辅助 | `#64748b` | 禁用图标 |
| 品牌 | `#3b82f6` | 激活状态 |
| 成功 | `#22c55e` | 正向语义 |
| 错误 | `#ef4444` | 负向语义 |
| AI | `#8b5cf6` | AI 功能 |

### 4.2 颜色代码

```css
:root {
  --icon-color-primary: #f8fafc;
  --icon-color-secondary: #94a3b8;
  --icon-color-muted: #64748b;
  --icon-color-active: #3b82f6;
  --icon-color-success: #22c55e;
  --icon-color-error: #ef4444;
  --icon-color-ai: #8b5cf6;
}

/* 图标颜色类 */
.icon-primary { color: var(--icon-color-primary); }
.icon-secondary { color: var(--icon-color-secondary); }
.icon-muted { color: var(--icon-color-muted); }
.icon-active { color: var(--icon-color-active); }
.icon-success { color: var(--icon-color-success); }
.icon-error { color: var(--icon-color-error); }
.icon-ai { color: var(--icon-color-ai); }
```

### 4.3 颜色使用示例

```html
<!-- 主要图标 -->
<i class="fa-solid fa-home icon icon-primary"></i>

<!-- 次要图标 -->
<i class="fa-solid fa-info-circle icon icon-secondary"></i>

<!-- 激活状态 -->
<i class="fa-solid fa-home icon icon-active"></i>

<!-- 语义颜色 -->
<i class="fa-solid fa-check-circle icon icon-success"></i>
<i class="fa-solid fa-times-circle icon icon-error"></i>
<i class="fa-solid fa-robot icon icon-ai"></i>
```

---

## 5. 图标使用场景

### 5.1 导航图标

| 场景 | 推荐图标 | 库 |
|------|----------|-----|
| 首页 | `fa-solid fa-home` | FontAwesome |
| 数据 | `fa-solid fa-chart-pie` | FontAwesome |
| 分析 | `fa-solid fa-chart-line` | FontAwesome |
| 报表 | `fa-solid fa-file-lines` | FontAwesome |
| 对话 | `fa-solid fa-comments` | FontAwesome |
| 设置 | `fa-solid fa-gear` | FontAwesome |

```html
<!-- 导航图标示例 -->
<nav class="sidebar-nav">
  <a href="/" class="sidebar-item active">
    <i class="fa-solid fa-home icon"></i>
    <span>首页</span>
  </a>
  <a href="/analytics" class="sidebar-item">
    <i class="fa-solid fa-chart-pie icon"></i>
    <span>数据分析</span>
  </a>
  <a href="/reports" class="sidebar-item">
    <i class="fa-solid fa-file-lines icon"></i>
    <span>报表中心</span>
  </a>
</nav>
```

### 5.2 操作图标

| 操作 | 推荐图标 | 库 |
|------|----------|-----|
| 新建 | `fa-solid fa-plus` | FontAwesome |
| 编辑 | `fa-solid fa-pen` | FontAwesome |
| 删除 | `fa-solid fa-trash` | FontAwesome |
| 保存 | `fa-solid fa-floppy-disk` | FontAwesome |
| 导出 | `fa-solid fa-download` | FontAwesome |
| 导入 | `fa-solid fa-upload` | FontAwesome |
| 搜索 | `fa-solid fa-magnifying-glass` | FontAwesome |
| 筛选 | `fa-solid fa-filter` | FontAwesome |
| 刷新 | `fa-solid fa-rotate-right` | FontAwesome |

```html
<!-- 操作图标示例 -->
<div class="toolbar">
  <button class="btn btn-primary">
    <i class="fa-solid fa-plus icon-sm"></i>
    新建报表
  </button>
  <button class="btn btn-icon btn-secondary">
    <i class="fa-solid fa-download icon"></i>
  </button>
  <button class="btn btn-icon btn-secondary">
    <i class="fa-solid fa-filter icon"></i>
  </button>
</div>
```

### 5.3 状态图标

| 状态 | 推荐图标 | 颜色 |
|------|----------|------|
| 成功 | `fa-solid fa-circle-check` | #22c55e |
| 错误 | `fa-solid fa-circle-xmark` | #ef4444 |
| 警告 | `fa-solid fa-triangle-exclamation` | #f59e0b |
| 信息 | `fa-solid fa-circle-info` | #3b82f6 |
| 加载 | `fa-solid fa-spinner` | #3b82f6 |
| AI | `fa-solid fa-wand-magic-sparkles` | #8b5cf6 |

```html
<!-- 状态图标示例 -->
<!-- 成功状态 -->
<div class="status success">
  <i class="fa-solid fa-circle-check icon-success"></i>
  <span>保存成功</span>
</div>

<!-- 错误状态 -->
<div class="status error">
  <i class="fa-solid fa-circle-xmark icon-error"></i>
  <span>连接失败</span>
</div>

<!-- AI 状态 -->
<div class="status ai">
  <i class="fa-solid fa-wand-magic-sparkles icon-ai"></i>
  <span>AI 分析完成</span>
</div>
```

### 5.4 指标图标

| 指标类型 | 推荐图标 | 颜色 |
|-----------|----------|------|
| 营收 | `fa-solid fa-sack-dollar` | #3b82f6 |
| 用户 | `fa-solid fa-users` | #8b5cf6 |
| 订单 | `fa-solid fa-cart-shopping` | #22c55e |
| 转化 | `fa-solid fa-arrow-trend-up` | #22c55e |
| 下降 | `fa-solid fa-arrow-trend-down` | #ef4444 |
| 持平 | `fa-solid fa-equals` | #f59e0b |

```html
<!-- 指标图标示例 -->
<div class="metric-card">
  <div class="metric-icon">
    <i class="fa-solid fa-sack-dollar icon-lg" style="color: #3b82f6;"></i>
  </div>
  <div class="metric-label">本月营收</div>
  <div class="metric-value">¥128,560</div>
  <div class="metric-trend positive">
    <i class="fa-solid fa-arrow-trend-up icon-sm"></i>
    +12.5%
  </div>
</div>
```

---

## 6. 自定义图标

### 6.1 SVG 内联图标

```html
<!-- 自定义 Logo 图标 -->
<svg width="32" height="32" viewBox="0 0 32 32" fill="none" xmlns="http://www.w3.org/2000/svg">
  <rect width="32" height="32" rx="8" fill="url(#gradient)"/>
  <path d="M10 16L14 20L22 12" stroke="#f8fafc" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <defs>
    <linearGradient id="gradient" x1="0" y1="0" x2="32" y2="32">
      <stop stop-color="#3b82f6"/>
      <stop offset="1" stop-color="#8b5cf6"/>
    </linearGradient>
  </defs>
</svg>

<!-- AI 图标 -->
<svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M12 2L13.5 7.5L19 9L13.5 10.5L12 16L10.5 10.5L5 9L10.5 7.5L12 2Z" fill="#8b5cf6"/>
  <path d="M7 14L8 17L11 18L8 19L7 22L6 19L3 18L6 17L7 14Z" fill="#8b5cf6" opacity="0.6"/>
  <path d="M17 14L18 17L21 18L18 19L17 22L16 19L13 18L16 17L17 14Z" fill="#8b5cf6" opacity="0.6"/>
</svg>
```

### 6.2 图标组件封装

```tsx
// Icon 组件示例 (React)
import React from 'react';

interface IconProps {
  name: string;
  size?: 'xs' | 'sm' | 'md' | 'lg' | 'xl';
  color?: string;
  className?: string;
}

export const Icon: React.FC<IconProps> = ({
  name,
  size = 'md',
  color,
  className = ''
}) => {
  const sizeClass = `icon-${size}`;
  
  return (
    <i 
      className={`fa-solid fa-${name} icon ${sizeClass} ${className}`}
      style={color ? { color } : undefined}
    />
  );
};

// 使用
<Icon name="chart-line" size="lg" color="#3b82f6" />
```

### 6.3 图标 SVG 规范

```xml
<!-- SVG 图标模板 -->
<svg 
  width="24" 
  height="24" 
  viewBox="0 0 24 24" 
  fill="none" 
  xmlns="http://www.w3.org/2000/svg"
  aria-hidden="true"
  focusable="false"
>
  <!-- 图标路径 -->
</svg>

<!-- 图标设计规范 -->
<!-- 1. viewBox 统一使用 24x24 -->
<!-- 2. stroke-width 统一使用 1.5px 或 2px -->
<!-- 3. 使用 currentColor 实现颜色继承 -->
<!-- 4. 添加 aria-hidden="true" 提高可访问性 -->
```

---

## 7. 图标禁忌

### 7.1 禁止使用的图标

| 图标 | 原因 | 替代方案 |
|------|------|----------|
| Emoji | 样式不一致 | 使用 SVG 图标 |
| 有版权图标 | 许可证问题 | 使用开源图标库 |
| 混合图标库 | 风格不统一 | 统一使用 FontAwesome |
| 彩色图标 | 深色主题不协调 | 使用单色图标 |

### 7.2 错误示例

```html
<!-- 错误：使用 Emoji -->
<span>📊</span>  <!-- 不要使用 -->

<!-- 错误：混用图标库 -->
<i class="fa-solid fa-home"></i>
<span class="material-icons">settings</span>  <!-- 不要混用 -->

<!-- 错误：彩色图标 -->
<i class="fa-solid fa-home" style="color: red;"></i>  <!-- 不要这样使用 -->

<!-- 正确：统一使用 FontAwesome + CSS 颜色 -->
<i class="fa-solid fa-home icon icon-primary"></i>
<i class="fa-solid fa-home icon icon-active"></i>
```

---

## 8. 可访问性

### 8.1 图标可访问性规范

```html
<!-- 带有文字说明的图标 -->
<button>
  <i class="fa-solid fa-home icon icon-primary" aria-hidden="true"></i>
  <span>返回首页</span>
</button>

<!-- 独立图标的替代文本 -->
<button aria-label="返回首页">
  <i class="fa-solid fa-home icon icon-primary" aria-hidden="true"></i>
</button>

<!-- 使用 aria-hidden 隐藏装饰性图标 -->
<div class="metric-card">
  <i class="fa-solid fa-sack-dollar icon-lg icon-secondary" aria-hidden="true"></i>
  <span>本月营收</span>
</div>
```

### 8.2 键盘导航

```css
/* 图标按钮焦点样式 */
.icon-button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 8px;
  border-radius: 8px;
  border: none;
  background: transparent;
  color: #94a3b8;
  cursor: pointer;
  transition: all 150ms ease;
}

.icon-button:hover {
  background: rgba(51, 65, 85, 0.3);
  color: #e2e8f0;
}

.icon-button:focus {
  outline: 2px solid #3b82f6;
  outline-offset: 2px;
}

.icon-button:focus:not(:focus-visible) {
  outline: none;
}

.icon-button:focus-visible {
  outline: 2px solid #3b82f6;
  outline-offset: 2px;
}
```

---

## 9. 图标速查表

### 9.1 常用图标速查

| 名称 | FontAwesome | Material Icons |
|------|-------------|----------------|
| 首页 | `fa-home` | `home` |
| 数据 | `fa-chart-pie` | `pie_chart` |
| 分析 | `fa-chart-line` | `analytics` |
| 报表 | `fa-file-lines` | `description` |
| 用户 | `fa-user` | `person` |
| 设置 | `fa-gear` | `settings` |
| 搜索 | `fa-magnifying-glass` | `search` |
| 通知 | `fa-bell` | `notifications` |
| 帮助 | `fa-circle-question` | `help` |
| 导出 | `fa-download` | `download` |
| 导入 | `fa-upload` | `upload` |
| 刷新 | `fa-rotate-right` | `refresh` |
| 删除 | `fa-trash` | `delete` |
| 编辑 | `fa-pen` | `edit` |
| 保存| `fa-floppy-disk` | `save` |
| 关闭 | `fa-xmark` | `close` |
| 展开 | `fa-chevron-down` | `expand_more` |
| 收起 | `fa-chevron-up` | `expand_less` |
| 菜单 | `fa-bars` | `menu` |
| 更多 | `fa-ellipsis` | `more_horiz` |

### 9.2 语义图标速查

| 语义 | 图标 | 颜色 |
|------|------|------|
| 成功 | `fa-circle-check` | #22c55e |
| 错误 | `fa-circle-xmark` | #ef4444 |
| 警告 | `fa-triangle-exclamation` | #f59e0b |
| 信息 | `fa-circle-info` | #3b82f6 |
| 增长 | `fa-arrow-trend-up` | #22c55e |
| 下降 | `fa-arrow-trend-down` | #ef4444 |
| AI | `fa-wand-magic-sparkles` | #8b5cf6 |

---

## 10. 附录

### 10.1 图标文件结构

```
icons/
├── fontawesome/      # FontAwesome 源文件
├── material/         # Material Icons 源文件
├── custom/           # 自定义 SVG 图标
│   ├── logo.svg
│   ├── ai-sparkle.svg
│   └── ...
└── sprite.svg        # SVG 雪碧图
```

### 10.2 版本历史

| 版本 | 日期 | 更新内容 |
|------|------|----------|
| 1.0.0 | 2026-04-07 | 初始版本发布 |
