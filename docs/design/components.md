# BizPilot AI 组件规范

## 1. 组件系统概述

组件库是 BizPilot AI 设计系统的核心，定义了产品中所有可复用 UI 元素的设计规范和交互行为。

### 1.1 组件分类

| 分类 | 组件类型 | 说明 |
|------|----------|------|
| 基础组件 | 按钮、图标、标签 | 最底层的原子组件 |
| 表单组件 | 输入框、下拉框、开关 | 用户输入控件 |
| 展示组件 | 卡片、表格、列表 | 内容展示容器 |
| 导航组件 | TabBar、侧边栏、面包屑 | 页面导航 |
| 反馈组件 | 弹窗、Toast、加载 | 用户操作反馈 |
| 图表组件 | 折线图、柱状图、饼图 | 数据可视化 |

---

## 2. 按钮组件 (Button)

### 2.1 按钮类型

| 类型 | 样式 | 用途 |
|------|------|------|
| Primary | 蓝色填充背景 | 主要操作，如提交、确认 |
| Secondary | 透明背景 + 边框 | 次要操作，如取消、返回 |
| Ghost | 透明背景，无边框 | 辅助操作，如重置 |
| Danger | 红色填充背景 | 危险操作，如删除 |

### 2.2 按钮规格

```css
/* 按钮基础样式 */
.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 12px 24px;
  font-size: 16px;
  font-weight: 500;
  line-height: 1;
  border-radius: 8px;
  border: none;
  cursor: pointer;
  transition: all 150ms ease;
  min-height: 44px; /* 触控友好 */
}

/* 主要按钮 */
.btn-primary {
  background: #3b82f6;
  color: #f8fafc;
}

.btn-primary:hover {
  background: #60a5fa;
}

.btn-primary:active {
  background: #2563eb;
  transform: scale(0.98);
}

.btn-primary:disabled {
  background: #1d4ed8;
  color: rgba(248, 250, 252, 0.5);
  cursor: not-allowed;
}

/* 次要按钮 */
.btn-secondary {
  background: transparent;
  color: #e2e8f0;
  border: 1px solid #334155;
}

.btn-secondary:hover {
  background: rgba(51, 65, 85, 0.3);
  border-color: #475569;
}

.btn-secondary:active {
  background: rgba(51, 65, 85, 0.5);
}

/* 幽灵按钮 */
.btn-ghost {
  background: transparent;
  color: #94a3b8;
}

.btn-ghost:hover {
  background: rgba(51, 65, 85, 0.2);
  color: #e2e8f0;
}

.btn-ghost:active {
  background: rgba(51, 65, 85, 0.4);
}

/* 危险按钮 */
.btn-danger {
  background: #ef4444;
  color: #f8fafc;
}

.btn-danger:hover {
  background: #f87171;
}

.btn-danger:active {
  background: #dc2626;
}
```

### 2.3 按钮尺寸

```css
/* 大按钮 */
.btn-lg {
  padding: 16px 32px;
  font-size: 18px;
  min-height: 52px;
  border-radius: 10px;
}

/* 中按钮 (默认) */
.btn-md {
  padding: 12px 24px;
  font-size: 16px;
  min-height: 44px;
}

/* 小按钮 */
.btn-sm {
  padding: 8px 16px;
  font-size: 14px;
  min-height: 36px;
  border-radius: 6px;
}

/* 图标按钮 */
.btn-icon {
  padding: 12px;
  min-width: 44px;
  min-height: 44px;
  border-radius: 8px;
}

.btn-icon.btn-sm {
  padding: 8px;
  min-width: 36px;
  min-height: 36px;
  border-radius: 6px;
}
```

### 2.4 按钮使用示例

```html
<!-- 主要按钮 -->
<button class="btn btn-primary">
  <svg width="20" height="20" viewBox="0 0 20 20" fill="currentColor">
    <path d="M10 3a1 1 0 011 1v5h5a1 1 0 110 2h-5v5a1 1 0 11-2 0v-5H4a1 1 0 110-2h5V4a1 1 0 011-1z"/>
  </svg>
  新建报表
</button>

<!-- 次要按钮 -->
<button class="btn btn-secondary">
  取消
</button>

<!-- 危险按钮 -->
<button class="btn btn-danger">
  <svg width="16" height="16" viewBox="0 0 20 20" fill="currentColor">
    <path fill-rule="evenodd" d="M9 2a1 1 0 00-.894.553L7.382 4H4a1 1 0 000 2v10a2 2 0 002 2h8a2 2 0 002-2V6a1 1 0 100-2h-3.382l-.724-1.447A1 1 0 0011 2H9zM7 8a1 1 0 012 0v6a1 1 0 11-2 0V8zm5-1a1 1 0 00-1 1v6a1 1 0 102 0V8a1 1 0 00-1-1z" clip-rule="evenodd"/>
  </svg>
  删除
</button>

<!-- 按钮组 -->
<div style="display: flex; gap: 12px;">
  <button class="btn btn-primary">确认</button>
  <button class="btn btn-secondary">取消</button>
</div>
```

---

## 3. 卡片组件 (Card)

### 3.1 卡片类型

| 类型 | 用途 | 特征 |
|------|------|------|
| 指标卡 | 展示关键数据指标 | 大数字、趋势指示器 |
| 项目卡 | 展示项目/任务信息 | 标题、描述、状态 |
| 对话卡 | AI 对话气泡 | 头像、消息内容 |
| 图表卡 | 承载图表内容 | 标题、图例、图表区域 |

### 3.2 卡片基础样式

```css
/* 卡片容器 */
.card {
  background: #1e293b;
  border: 1px solid #334155;
  border-radius: 12px;
  padding: 20px;
  transition: border-color 200ms ease, box-shadow 200ms ease;
}

.card:hover {
  border-color: #475569;
}

/* 卡片悬停效果 */
.card-interactive:hover {
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
}

/* 卡片内边距变体 */
.card-compact {
  padding: 16px;
}

.card-spacious {
  padding: 24px;
}
```

### 3.3 指标卡

```css
/* 指标卡 */
.metric-card {
  background: #1e293b;
  border: 1px solid #334155;
  border-radius: 12px;
  padding: 20px;
}

.metric-label {
  font-size: 14px;
  color: #94a3b8;
  margin-bottom: 8px;
}

.metric-value {
  font-family: var(--font-family-numeric);
  font-size: 32px;
  font-weight: 700;
  color: #f8fafc;
  margin-bottom: 8px;
  font-variant-numeric: tabular-nums;
}

.metric-trend {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  font-size: 14px;
  font-weight: 500;
}

.metric-trend.positive {
  color: #22c55e;
}

.metric-trend.negative {
  color: #ef4444;
}

.metric-trend.neutral {
  color: #f59e0b;
}

/* 大指标卡 */
.metric-card-lg .metric-value {
  font-size: 40px;
}
```

```html
<!-- 指标卡示例 -->
<div class="metric-card">
  <div class="metric-label">本月营收</div>
  <div class="metric-value">¥128,560</div>
  <div class="metric-trend positive">
    <svg width="16" height="16" viewBox="0 0 20 20" fill="currentColor">
      <path fill-rule="evenodd" d="M5.293 9.707a1 1 0 010-1.414l4-4a1 1 0 011.414 0l4 4a1 1 0 01-1.414 1.414L11 7.414V15a1 1 0 11-2 0V7.414L6.707 9.707a1 1 0 01-1.414 0z" clip-rule="evenodd"/>
    </svg>
    +12.5%
  </div>
</div>

<!-- 网格布局 -->
<div style="display: grid; grid-template-columns: repeat(4, 1fr); gap: 24px;">
  <div class="metric-card">...</div>
  <div class="metric-card">...</div>
  <div class="metric-card">...</div>
  <div class="metric-card">...</div>
</div>
```

### 3.4 项目卡

```css
/* 项目卡片 */
.project-card {
  background: #1e293b;
  border: 1px solid #334155;
  border-radius: 12px;
  padding: 20px;
  cursor: pointer;
  transition: all 200ms ease;
}

.project-card:hover {
  border-color: #3b82f6;
  background: rgba(59, 130, 246, 0.05);
}

.project-card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 12px;
}

.project-card-title {
  font-size: 16px;
  font-weight: 600;
  color: #f8fafc;
}

.project-card-desc {
  font-size: 14px;
  color: #94a3b8;
  line-height: 1.5;
  margin-bottom: 16px;
}

.project-card-footer {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding-top: 16px;
  border-top: 1px solid #334155;
}

/* 状态标签 */
.status-badge {
  display: inline-flex;
  align-items: center;
  padding: 4px 10px;
  font-size: 12px;
  font-weight: 500;
  border-radius: 9999px;
}

.status-badge.success {
  background: rgba(34, 197, 94, 0.1);
  color: #22c55e;
}

.status-badge.warning {
  background: rgba(245, 158, 11, 0.1);
  color: #f59e0b;
}

.status-badge.error {
  background: rgba(239, 68, 68, 0.1);
  color: #ef4444;
}

.status-badge.ai {
  background: rgba(139, 92, 246, 0.1);
  color: #8b5cf6;
}
```

### 3.5 对话卡

```css
/* 对话卡片 */
.chat-card {
  display: flex;
  gap: 12px;
  padding: 16px 0;
}

.chat-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background: #334155;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.chat-avatar.ai {
  background: linear-gradient(135deg, #8b5cf6, #3b82f6);
}

.chat-content {
  flex: 1;
  min-width: 0;
}

.chat-bubble {
  background: #334155;
  border-radius: 12px 12px 12px 4px;
  padding: 12px 16px;
  color: #e2e8f0;
  font-size: 14px;
  line-height: 1.6;
}

.chat-bubble.user {
  background: #3b82f6;
  color: #f8fafc;
  border-radius: 12px 12px 4px 12px;
}

.chat-time {
  font-size: 12px;
  color: #64748b;
  margin-top: 4px;
}
```

---

## 4. 输入组件 (Input)

### 4.1 输入框

```css
/* 输入框基础样式 */
.input {
  width: 100%;
  padding: 12px 16px;
  font-size: 16px;
  color: #f8fafc;
  background: #0f172a;
  border: 1px solid #334155;
  border-radius: 8px;
  outline: none;
  transition: border-color 150ms ease, box-shadow 150ms ease;
}

.input::placeholder {
  color: #64748b;
}

.input:focus {
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
}

.input:disabled {
  background: #1e293b;
  color: #64748b;
  cursor: not-allowed;
}

.input.error {
  border-color: #ef4444;
}

.input.error:focus {
  box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.2);
}

/* 输入框尺寸 */
.input-sm {
  padding: 8px 12px;
  font-size: 14px;
  border-radius: 6px;
}

.input-lg {
  padding: 16px 20px;
  font-size: 18px;
  border-radius: 10px;
}

/* 带图标的输入框 */
.input-wrapper {
  position: relative;
}

.input-icon {
  position: absolute;
  left: 12px;
  top: 50%;
  transform: translateY(-50%);
  color: #64748b;
  pointer-events: none;
}

.input-with-icon {
  padding-left: 44px;
}

/* 输入框组 */
.input-group {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.input-label {
  font-size: 14px;
  font-weight: 500;
  color: #e2e8f0;
}

.input-hint {
  font-size: 12px;
  color: #64748b;
}

.input-error {
  font-size: 12px;
  color: #ef4444;
}
```

### 4.2 搜索框

```css
/* 搜索框 */
.search-input {
  position: relative;
}

.search-input .input {
  padding-left: 44px;
  padding-right: 44px;
}

.search-icon {
  position: absolute;
  left: 14px;
  top: 50%;
  transform: translateY(-50%);
  color: #64748b;
}

.search-clear {
  position: absolute;
  right: 8px;
  top: 50%;
  transform: translateY(-50%);
  padding: 4px;
  color: #64748b;
  cursor: pointer;
  border-radius: 4px;
}

.search-clear:hover {
  background: rgba(100, 116, 139, 0.2);
  color: #94a3b8;
}

/* 搜索建议下拉 */
.search-suggestions {
  position: absolute;
  top: 100%;
  left: 0;
  right: 0;
  margin-top: 4px;
  background: #1e293b;
  border: 1px solid #334155;
  border-radius: 8px;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.4);
  z-index: 100;
  overflow: hidden;
}

.suggestion-item {
  padding: 12px 16px;
  color: #e2e8f0;
  cursor: pointer;
  transition: background 150ms ease;
}

.suggestion-item:hover {
  background: rgba(59, 130, 246, 0.1);
}

.suggestion-item.highlight {
  background: rgba(59, 130, 246, 0.15);
}
```

### 4.3 选择器

```css
/* 选择器 */
.select {
  position: relative;
  width: 100%;
}

.select-trigger {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 12px 16px;
  background: #0f172a;
  border: 1px solid #334155;
  border-radius: 8px;
  color: #f8fafc;
  font-size: 16px;
  cursor: pointer;
  transition: border-color 150ms ease;
}

.select-trigger:hover {
  border-color: #475569;
}

.select-trigger:focus {
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
}

.select-trigger.open {
  border-color: #3b82f6;
  border-bottom-left-radius: 0;
  border-bottom-right-radius: 0;
}

.select-arrow {
  color: #64748b;
  transition: transform 200ms ease;
}

.select-trigger.open .select-arrow {
  transform: rotate(180deg);
}

.select-dropdown {
  position: absolute;
  top: 100%;
  left: 0;
  right: 0;
  margin-top: 2px;
  background: #1e293b;
  border: 1px solid #3b82f6;
  border-top: none;
  border-bottom-left-radius: 8px;
  border-bottom-right-radius: 8px;
  max-height: 240px;
  overflow-y: auto;
  z-index: 50;
}

.select-option {
  padding: 12px 16px;
  color: #e2e8f0;
  cursor: pointer;
  transition: background 150ms ease;
}

.select-option:hover {
  background: rgba(59, 130, 246, 0.1);
}

.select-option.selected {
  background: rgba(59, 130, 246, 0.15);
  color: #60a5fa;
}
```

### 4.4 开关

```css
/* 开关 */
.toggle {
  position: relative;
  display: inline-flex;
  align-items: center;
  cursor: pointer;
}

.toggle-input {
  position: absolute;
  opacity: 0;
  width: 0;
  height: 0;
}

.toggle-track {
  width: 44px;
  height: 24px;
  background: #334155;
  border-radius: 12px;
  transition: background 200ms ease;
}

.toggle-input:checked + .toggle-track {
  background: #3b82f6;
}

.toggle-thumb {
  position: absolute;
  top: 2px;
  left: 2px;
  width: 20px;
  height: 20px;
  background: #f8fafc;
  border-radius: 50%;
  transition: transform 200ms ease;
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.3);
}

.toggle-input:checked ~ .toggle-thumb {
  transform: translateX(20px);
}

.toggle-input:focus + .toggle-track {
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
}
```

---

## 5. 导航组件 (Navigation)

### 5.1 底部 TabBar

```css
/* TabBar 容器 */
.tabbar {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  display: flex;
  justify-content: space-around;
  padding: 8px 16px;
  padding-bottom: max(8px, env(safe-area-inset-bottom));
  background: #1e293b;
  border-top: 1px solid #334155;
  z-index: 100;
}

/* TabBar 项 */
.tabbar-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
  padding: 8px 16px;
  color: #64748b;
  text-decoration: none;
  transition: color 150ms ease;
}

.tabbar-item:hover {
  color: #94a3b8;
}

.tabbar-item.active {
  color: #3b82f6;
}

.tabbar-icon {
  width: 24px;
  height: 24px;
}

.tabbar-label {
  font-size: 10px;
  font-weight: 500;
}

/* 带有徽章的 TabBar 项 */
.tabbar-item.has-badge {
  position: relative;
}

.tabbar-badge {
  position: absolute;
  top: 4px;
  right: 12px;
  min-width: 16px;
  height: 16px;
  padding: 0 4px;
  background: #ef4444;
  color: #f8fafc;
  font-size: 10px;
  font-weight: 600;
  border-radius: 8px;
  display: flex;
  align-items: center;
  justify-content: center;
}
```

### 5.2 侧边栏

```css
/* 侧边栏容器 */
.sidebar {
  position: fixed;
  top: 0;
  left: 0;
  width: 240px;
  height: 100vh;
  background: #1e293b;
  border-right: 1px solid #334155;
  display: flex;
  flex-direction: column;
  z-index: 50;
}

.sidebar-header {
  padding: 20px;
  border-bottom: 1px solid #334155;
}

.sidebar-logo {
  display: flex;
  align-items: center;
  gap: 12px;
}

.sidebar-logo-icon {
  width: 32px;
  height: 32px;
  background: linear-gradient(135deg, #3b82f6, #8b5cf6);
  border-radius: 8px;
}

.sidebar-logo-text {
  font-size: 18px;
  font-weight: 600;
  color: #f8fafc;
}

.sidebar-nav {
  flex: 1;
  padding: 16px 12px;
  overflow-y: auto;
}

.sidebar-section {
  margin-bottom: 24px;
}

.sidebar-section-title {
  font-size: 11px;
  font-weight: 600;
  color: #64748b;
  text-transform: uppercase;
  letter-spacing: 0.05em;
  padding: 0 12px;
  margin-bottom: 8px;
}

.sidebar-item {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 10px 12px;
  color: #94a3b8;
  text-decoration: none;
  border-radius: 8px;
  transition: all 150ms ease;
}

.sidebar-item:hover {
  background: rgba(51, 65, 85, 0.3);
  color: #e2e8f0;
}

.sidebar-item.active {
  background: rgba(59, 130, 246, 0.15);
  color: #3b82f6;
}

.sidebar-item-icon {
  width: 20px;
  height: 20px;
  flex-shrink: 0;
}

.sidebar-item-text {
  font-size: 14px;
  font-weight: 500;
}

/* 收起状态 */
.sidebar.collapsed {
  width: 64px;
}

.sidebar.collapsed .sidebar-item-text,
.sidebar.collapsed .sidebar-section-title {
  display: none;
}

.sidebar.collapsed .sidebar-item {
  justify-content: center;
  padding: 12px;
}
```

---

## 6. 图表组件 (Charts)

### 6.1 图表容器

```css
/* 图表卡片 */
.chart-card {
  background: #1e293b;
  border: 1px solid #334155;
  border-radius: 12px;
  padding: 20px;
}

.chart-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 20px;
}

.chart-title {
  font-size: 16px;
  font-weight: 600;
  color: #f8fafc;
}

.chart-actions {
  display: flex;
  gap: 8px;
}

.chart-container {
  position: relative;
  width: 100%;
  height: 300px;
}

/* 图表图例 */
.chart-legend {
  display: flex;
  flex-wrap: wrap;
  gap: 16px;
  margin-top: 16px;
  padding-top: 16px;
  border-top: 1px solid #334155;
}

.legend-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 12px;
  color: #94a3b8;
}

.legend-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
}

.legend-line {
  width: 16px;
  height: 2px;
}
```

### 6.2 折线图样式

```css
/* 折线图 */
.line-chart {
  width: 100%;
  height: 100%;
}

.line-chart .line {
  fill: none;
  stroke-width: 2;
}

.line-chart .area {
  opacity: 0.1;
}

.line-chart .dot {
  r: 4;
  stroke-width: 2;
  stroke: #1e293b;
}

.line-chart .grid line {
  stroke: #334155;
  stroke-dasharray: 4;
}

.line-chart .axis text {
  fill: #64748b;
  font-size: 12px;
}

.line-chart .tooltip {
  background: #0f172a;
  border: 1px solid #334155;
  border-radius: 6px;
  padding: 8px 12px;
  font-size: 12px;
  color: #f8fafc;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.4);
}
```

### 6.3 柱状图样式

```css
/* 柱状图 */
.bar-chart {
  width: 100%;
  height: 100%;
}

.bar-chart .bar {
  border-radius: 4px 4px 0 0;
}

.bar-chart .bar:hover {
  opacity: 0.8;
}

.bar-chart .axis text {
  fill: #64748b;
  font-size: 12px;
}

.bar-chart .value-label {
  fill: #f8fafc;
  font-size: 12px;
  font-weight: 500;
  text-anchor: middle;
}
```

### 6.4 饼图样式

```css
/* 饼图 */
.pie-chart {
  width: 100%;
  height: 100%;
}

.pie-chart .slice {
  stroke: #1e293b;
  stroke-width: 2;
}

.pie-chart .center-text {
  text-anchor: middle;
}

.pie-chart .center-value {
  font-size: 24px;
  font-weight: 700;
  fill: #f8fafc;
}

.pie-chart .center-label {
  font-size: 12px;
  fill: #94a3b8;
}
```

---

## 7. 状态组件 (States)

### 7.1 加载状态

```css
/* 加载动画 */
.spinner {
  width: 24px;
  height: 24px;
  border: 2px solid #334155;
  border-top-color: #3b82f6;
  border-radius: 50%;
  animation: spin 0.8s linear infinite;
}

@keyframes spin {
  to { transform: rotate(360deg); }
}

/* 骨架屏 */
.skeleton {
  background: linear-gradient(
    90deg,
    #1e293b 25%,
    #334155 50%,
    #1e293b 75%
  );
  background-size: 200% 100%;
  animation: shimmer 1.5s infinite;
  border-radius: 4px;
}

@keyframes shimmer {
  0% { background-position: 200% 0; }
  100% { background-position: -200% 0; }
}

.skeleton-text {
  height: 16px;
  margin-bottom: 8px;
}

.skeleton-text:last-child {
  width: 60%;
}

.skeleton-title {
  height: 24px;
  width: 40%;
  margin-bottom: 16px;
}

.skeleton-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
}

/* 加载提示 */
.loading-text {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12px;
  color: #94a3b8;
  font-size: 14px;
}
```

```html
<!-- 加载状态示例 -->
<div class="loading-text">
  <div class="spinner"></div>
  <span>正在加载...</span>
</div>

<!-- 骨架屏示例 -->
<div class="card">
  <div class="skeleton skeleton-title"></div>
  <div class="skeleton skeleton-text"></div>
  <div class="skeleton skeleton-text"></div>
  <div class="skeleton skeleton-text"></div>
</div>
```

### 7.2 空状态

```css
/* 空状态 */
.empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 48px 24px;
  text-align: center;
}

.empty-state-icon {
  width: 80px;
  height: 80px;
  margin-bottom: 24px;
  color: #475569;
}

.empty-state-title {
  font-size: 18px;
  font-weight: 600;
  color: #e2e8f0;
  margin-bottom: 8px;
}

.empty-state-desc {
  font-size: 14px;
  color: #64748b;
  margin-bottom: 24px;
  max-width: 320px;
}
```

```html
<!-- 空状态示例 -->
<div class="empty-state">
  <svg class="empty-state-icon" viewBox="0 0 80 80" fill="none" stroke="currentColor" stroke-width="1.5">
    <rect x="10" y="10" width="60" height="60" rx="8"/>
    <path d="M30 35h20M30 45h12"/>
  </svg>
  <h3 class="empty-state-title">暂无数据</h3>
  <p class="empty-state-desc">当前没有可显示的数据，请先添加一些内容。</p>
  <button class="btn btn-primary">添加数据</button>
</div>
```

### 7.3 错误状态

```css
/* 错误状态 */
.error-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 48px 24px;
  text-align: center;
}

.error-state-icon {
  width: 80px;
  height: 80px;
  margin-bottom: 24px;
  color: #ef4444;
}

.error-state-title {
  font-size: 18px;
  font-weight: 600;
  color: #e2e8f0;
  margin-bottom: 8px;
}

.error-state-desc {
  font-size: 14px;
  color: #64748b;
  margin-bottom: 24px;
  max-width: 320px;
}
```

---

## 8. 附录

### 8.1 组件状态速查

| 组件 | 默认 | 悬停 | 激活 | 禁用 |
|------|------|------|------|------|
| Primary 按钮 | #3b82f6 | #60a5fa | #2563eb | #1d4ed8 + 50% opacity |
| Secondary 按钮 | transparent + border | bg 20% | bg 40% | 50% opacity |
| 输入框 | border #334155 | border #475569 | border #3b82f6 + shadow | bg #1e293b |
| 卡片 | border #334155 | border #475569 | - | - |

### 8.2 版本历史

| 版本 | 日期 | 更新内容 |
|------|------|----------|
| 1.0.0 | 2026-04-07 | 初始版本发布 |
