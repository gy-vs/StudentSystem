# 学生管理系统 - UI设计规范

## 1. 设计理念

### 1.1 设计原则
- **简洁高效**: 减少视觉噪音，突出核心功能
- **层次清晰**: 通过颜色、间距、字重建立视觉层次
- **操作友好**: 提供清晰的操作反馈和引导
- **专业现代**: 采用扁平化设计，符合企业级应用审美

### 1.2 设计框架
- **UI框架**: Bootstrap 5.3
- **图标库**: Bootstrap Icons
- **字体**: 系统默认字体栈

---

## 2. 色彩系统

### 2.1 主色调
```css
:root {
    /* 主色 - 科技蓝 */
    --primary-color: #4361ee;
    --primary-hover: #3a56d4;
    --primary-light: #eef2ff;
    
    /* 辅助色 */
    --secondary-color: #6c757d;
    --secondary-hover: #5a6268;
    
    /* 功能色 */
    --success-color: #10b981;
    --warning-color: #f59e0b;
    --danger-color: #ef4444;
    --info-color: #3b82f6;
}
```

### 2.2 中性色
```css
:root {
    /* 背景色 */
    --bg-primary: #f8fafc;      /* 页面背景 */
    --bg-secondary: #ffffff;     /* 卡片背景 */
    --bg-tertiary: #f1f5f9;     /* 表格斑马纹 */
    
    /* 文字色 */
    --text-primary: #1e293b;    /* 主要文字 */
    --text-secondary: #64748b;  /* 次要文字 */
    --text-muted: #94a3b8;      /* 禁用/提示文字 */
    
    /* 边框色 */
    --border-color: #e2e8f0;
    --border-focus: #4361ee;
}
```

### 2.3 色彩应用规则
| 场景 | 颜色 | 说明 |
|------|------|------|
| 主按钮/活动Tab | `--primary-color` | 操作主入口 |
| 新增操作 | `--success-color` | 新增按钮 |
| 编辑操作 | `--info-color` | 编辑按钮 |
| 删除操作 | `--danger-color` | 删除按钮 |
| 取消/关闭 | `--secondary-color` | 次要操作 |

---

## 3. 字体排版

### 3.1 字体栈
```css
:root {
    --font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, 
                   "Helvetica Neue", Arial, "Noto Sans SC", sans-serif;
    --font-mono: SFMono-Regular, Menlo, Monaco, Consolas, monospace;
}
```

### 3.2 字号规范
| 层级 | 字号 | 字重 | 行高 | 应用场景 |
|------|------|------|------|----------|
| H1 | 24px | 600 | 1.3 | 页面标题 |
| H2 | 20px | 600 | 1.4 | 卡片标题 |
| H3 | 16px | 600 | 1.5 | 模块标题 |
| Body | 14px | 400 | 1.6 | 正文内容 |
| Small | 12px | 400 | 1.5 | 辅助说明 |

---

## 4. 间距系统

### 4.1 基础间距
```css
:root {
    --spacing-xs: 4px;
    --spacing-sm: 8px;
    --spacing-md: 16px;
    --spacing-lg: 24px;
    --spacing-xl: 32px;
    --spacing-2xl: 48px;
}
```

### 4.2 应用规则
| 场景 | 间距 | 说明 |
|------|------|------|
| 页面边距 | 24px | 内容区四周留白 |
| 卡片内边距 | 20px | 卡片内容留白 |
| 表单间距 | 16px | 表单元素间距 |
| 按钮间距 | 8px | 按钮组间距 |

---

## 5. 圆角与阴影

### 5.1 圆角规范
```css
:root {
    --radius-sm: 4px;      /* 按钮、输入框 */
    --radius-md: 8px;      /* 卡片、弹窗 */
    --radius-lg: 12px;     /* 大卡片 */
    --radius-full: 9999px; /* 头像、标签 */
}
```

### 5.2 阴影规范
```css
:root {
    /* 卡片阴影 */
    --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);
    --shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
    --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
    
    /* 弹窗阴影 */
    --shadow-modal: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
}
```

---

## 6. 组件规范

### 6.1 按钮 (Button)

#### 样式定义
```css
/* 主按钮 */
.btn-primary {
    background: var(--primary-color);
    border: none;
    color: #fff;
    padding: 8px 16px;
    border-radius: var(--radius-sm);
    font-weight: 500;
    transition: all 0.2s ease;
}

.btn-primary:hover {
    background: var(--primary-hover);
    transform: translateY(-1px);
    box-shadow: var(--shadow-sm);
}

/* 操作按钮尺寸 */
.btn-sm { padding: 4px 12px; font-size: 12px; }
.btn-md { padding: 8px 16px; font-size: 14px; }
```

#### 按钮类型
| 类型 | 样式 | 场景 |
|------|------|------|
| Primary | 蓝色填充 | 主要操作（登录、保存） |
| Success | 绿色填充 | 新增操作 |
| Info | 浅蓝填充 | 编辑操作 |
| Danger | 红色填充 | 删除操作 |
| Secondary | 灰色边框 | 取消、关闭 |

### 6.2 表单 (Form)

#### 输入框
```css
.form-control {
    border: 1px solid var(--border-color);
    border-radius: var(--radius-sm);
    padding: 8px 12px;
    font-size: 14px;
    transition: border-color 0.2s, box-shadow 0.2s;
}

.form-control:focus {
    border-color: var(--primary-color);
    box-shadow: 0 0 0 3px var(--primary-light);
    outline: none;
}
```

#### 表单布局
- 标签位于输入框上方
- 标签与输入框间距: 6px
- 表单项间距: 16px
- 必填项标签后带红色 * 号

### 6.3 表格 (Table)

#### 样式定义
```css
.table {
    width: 100%;
    border-collapse: collapse;
    font-size: 14px;
}

.table th {
    background: var(--bg-tertiary);
    color: var(--text-secondary);
    font-weight: 600;
    padding: 12px 16px;
    text-align: left;
    border-bottom: 2px solid var(--border-color);
}

.table td {
    padding: 12px 16px;
    border-bottom: 1px solid var(--border-color);
    color: var(--text-primary);
}

.table tbody tr:hover {
    background: var(--primary-light);
}
```

#### 表格功能
- 表头固定，内容滚动
- 悬停行高亮
- 操作列右对齐
- 支持斑马纹（可选）

### 6.4 卡片 (Card)

```css
.card {
    background: var(--bg-secondary);
    border-radius: var(--radius-md);
    box-shadow: var(--shadow-sm);
    border: 1px solid var(--border-color);
}

.card-header {
    padding: 16px 20px;
    border-bottom: 1px solid var(--border-color);
    font-weight: 600;
    font-size: 16px;
}

.card-body {
    padding: 20px;
}
```

### 6.5 模态框 (Modal)

```css
.modal-content {
    border-radius: var(--radius-md);
    box-shadow: var(--shadow-modal);
    border: none;
}

.modal-header {
    padding: 16px 20px;
    border-bottom: 1px solid var(--border-color);
}

.modal-body {
    padding: 20px;
}

.modal-footer {
    padding: 12px 20px;
    border-top: 1px solid var(--border-color);
    gap: 8px;
}
```

### 6.6 导航标签页 (Tabs)

```css
.nav-tabs {
    border-bottom: 2px solid var(--border-color);
    gap: 4px;
}

.nav-tabs .nav-link {
    color: var(--text-secondary);
    padding: 12px 20px;
    border: none;
    border-bottom: 2px solid transparent;
    margin-bottom: -2px;
    font-weight: 500;
    transition: all 0.2s ease;
}

.nav-tabs .nav-link:hover {
    color: var(--primary-color);
    background: var(--primary-light);
}

.nav-tabs .nav-link.active {
    color: var(--primary-color);
    border-bottom-color: var(--primary-color);
    background: transparent;
}
```

### 6.7 Toast提示

```css
.toast {
    position: fixed;
    top: 20px;
    right: 20px;
    z-index: 9999;
    min-width: 280px;
    padding: 12px 16px;
    border-radius: var(--radius-md);
    box-shadow: var(--shadow-lg);
    animation: slideIn 0.3s ease;
}

.toast-success { background: #d1fae5; color: #065f46; }
.toast-error { background: #fee2e2; color: #991b1b; }
.toast-warning { background: #fef3c7; color: #92400e; }
```

---

## 7. 页面布局

### 7.1 整体结构
```
┌─────────────────────────────────────────────────────────┐
│                     顶部导航栏 (60px)                     │
│  Logo          Tab页签          用户信息 | 退出          │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  ┌─────────────────────────────────────────────────┐   │
│  │              工具栏 (搜索 + 操作按钮)              │   │
│  └─────────────────────────────────────────────────┘   │
│                                                         │
│  ┌─────────────────────────────────────────────────┐   │
│  │                                                 │   │
│  │                  数据表格区域                    │   │
│  │                                                 │   │
│  └─────────────────────────────────────────────────┘   │
│                                                         │
│  ┌─────────────────────────────────────────────────┐   │
│  │                   分页组件                       │   │
│  └─────────────────────────────────────────────────┘   │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

### 7.2 登录页布局
```
┌─────────────────────────────────────────────────────────┐
│                                                         │
│                    (渐变背景)                            │
│                                                         │
│            ┌───────────────────────────┐               │
│            │          Logo             │               │
│            │      学生管理系统           │               │
│            │                           │               │
│            │   ┌─────────────────┐    │               │
│            │   │    用户名        │    │               │
│            │   └─────────────────┘    │               │
│            │   ┌─────────────────┐    │               │
│            │   │    密码          │    │               │
│            │   └─────────────────┘    │               │
│            │                           │               │
│            │   ┌─────────────────┐    │               │
│            │   │     登 录        │    │               │
│            │   └─────────────────┘    │               │
│            └───────────────────────────┘               │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

### 7.3 响应式断点
| 断点 | 宽度 | 说明 |
|------|------|------|
| xs | < 576px | 移动端（表格横向滚动） |
| sm | ≥ 576px | 平板竖屏 |
| md | ≥ 768px | 平板横屏 |
| lg | ≥ 992px | 桌面端 |
| xl | ≥ 1200px | 大屏桌面 |

---

## 8. 交互规范

### 8.1 状态反馈
| 状态 | 表现形式 |
|------|----------|
| 加载中 | 按钮显示Spinner + "处理中..." |
| 成功 | 绿色Toast提示，2秒后消失 |
| 失败 | 红色Toast提示，需手动关闭 |
| 确认 | 弹出确认对话框 |

### 8.2 动画时长
- 过渡动画: 200ms
- 弹窗出现: 300ms
- Toast滑入: 300ms

### 8.3 操作流程
#### 新增流程
1. 点击"新增"按钮
2. 弹出模态框，显示空表单
3. 填写表单，点击"保存"
4. 验证通过 → 提交 → 成功提示 → 关闭弹窗 → 刷新列表

#### 编辑流程
1. 点击行内"编辑"按钮
2. 弹出模态框，表单预填数据
3. 修改内容，点击"保存"
4. 验证通过 → 提交 → 成功提示 → 关闭弹窗 → 刷新列表

#### 删除流程
1. 点击行内"删除"按钮
2. 弹出确认对话框 "确定要删除吗？"
3. 点击"确定" → 删除 → 成功提示 → 刷新列表

---

## 9. 图标规范

### 9.1 使用Bootstrap Icons
```html
<!-- 引入 -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
```

### 9.2 常用图标
| 功能 | 图标 | Class |
|------|------|-------|
| 新增 | ➕ | `bi-plus-lg` |
| 编辑 | ✏️ | `bi-pencil` |
| 删除 | 🗑️ | `bi-trash` |
| 搜索 | 🔍 | `bi-search` |
| 刷新 | 🔄 | `bi-arrow-clockwise` |
| 用户 | 👤 | `bi-person` |
| 退出 | 🚪 | `bi-box-arrow-right` |
| 学生 | 🎓 | `bi-mortarboard` |
| 课程 | 📚 | `bi-book` |
| 成绩 | 📊 | `bi-bar-chart` |
| 教师 | 👨‍🏫 | `bi-person-badge` |

---

## 10. 设计预览

### 10.1 登录页预览
- 背景: 渐变色 (#4361ee → #7c3aed)
- 登录卡片: 白色，圆角12px，阴影
- 卡片宽度: 400px
- Logo + 标题居中

### 10.2 主页面预览
- 导航栏: 白色背景，底部阴影
- 内容区: 浅灰背景 (#f8fafc)
- 表格卡片: 白色背景，轻阴影
- Tab高亮: 蓝色下划线

---

## 版本记录

| 版本 | 日期 | 说明 |
|------|------|------|
| v1.0 | 2026-02-23 | 初始设计规范 |
