<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>学生管理系统</title>
    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&family=JetBrains+Mono:wght@400;500&display=swap" rel="stylesheet">
    <!-- Tailwind & Lucide Icons -->
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['"Plus Jakarta Sans"', 'system-ui', 'sans-serif'],
                        mono: ['"JetBrains Mono"', 'monospace'],
                    },
                    colors: {
                        canvas: '#FAFAFA',
                        surface: '#FFFFFF',
                        obsidian: '#111111',
                        charcoal: '#333333',
                        subtle: '#737373',
                        border: '#E5E5E5',
                        accent: '#252525',
                    },
                }
            }
        }
    </script>
    <style>
        html { scroll-behavior: smooth; }
        body {
            margin: 0;
            background-color: #FAFAFA;
            -webkit-font-smoothing: antialiased;
            -moz-osx-font-smoothing: grayscale;
        }
        .technical-grid {
            background-size: 32px 32px;
            background-image:
                linear-gradient(to right, rgba(0, 0, 0, 0.02) 1px, transparent 1px),
                linear-gradient(to bottom, rgba(0, 0, 0, 0.02) 1px, transparent 1px);
        }
        
        /* Transitions */
        .transition-smooth { transition: all 0.3s cubic-bezier(0.2, 0.8, 0.2, 1); }
        
        /* Premium Card */
        .premium-card {
            background: #FFFFFF;
            border: 1px solid #E5E5E5;
            box-shadow: 0 1px 3px rgba(0,0,0,0.02), 0 4px 12px -2px rgba(0,0,0,0.04);
            transition: all 0.3s cubic-bezier(0.2, 0.8, 0.2, 1);
        }
        .premium-card:hover {
            box-shadow: 0 2px 4px rgba(0,0,0,0.03), 0 8px 16px -4px rgba(0,0,0,0.06);
            border-color: #D4D4D4;
        }
        
        /* Nav Tab */
        .nav-tab {
            position: relative;
            transition: all 0.3s cubic-bezier(0.2, 0.8, 0.2, 1);
        }
        .nav-tab::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            width: 0;
            height: 2px;
            background: #111111;
            transition: all 0.3s cubic-bezier(0.2, 0.8, 0.2, 1);
            transform: translateX(-50%);
        }
        .nav-tab:hover { color: #111111; }
        .nav-tab.active {
            color: #111111;
            font-weight: 600;
        }
        .nav-tab.active::after {
            width: 100%;
        }
        
        /* Table */
        .data-table th {
            background: #F8FAFC;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            font-size: 12px;
        }
        .data-table tbody tr {
            transition: all 0.2s ease;
        }
        .data-table tbody tr:hover {
            background: #F8FAFC;
        }
        
        /* Button Styles */
        .btn-obsidian {
            background: #111111;
            color: white;
            transition: all 0.3s cubic-bezier(0.2, 0.8, 0.2, 1);
        }
        .btn-obsidian:hover {
            background: #252525;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px -2px rgba(17,17,17,0.25);
        }
        .btn-obsidian:active { transform: translateY(0); }
        
        .btn-outline {
            background: white;
            border: 1px solid #E5E5E5;
            color: #111111;
            transition: all 0.3s cubic-bezier(0.2, 0.8, 0.2, 1);
        }
        .btn-outline:hover {
            border-color: #111111;
            background: #FAFAFA;
        }
        
        .btn-danger {
            background: #FEF2F2;
            color: #DC2626;
            border: 1px solid #FECACA;
            transition: all 0.3s cubic-bezier(0.2, 0.8, 0.2, 1);
        }
        .btn-danger:hover {
            background: #FEE2E2;
            border-color: #F87171;
        }
        
        .btn-icon {
            transition: all 0.2s ease;
        }
        .btn-icon:hover {
            transform: scale(1.05);
        }
        
        /* Input */
        .input-field {
            transition: all 0.3s cubic-bezier(0.2, 0.8, 0.2, 1);
        }
        .input-field:focus {
            border-color: #111111;
            box-shadow: 0 0 0 3px rgba(17, 17, 17, 0.06);
        }
        
        /* Badge */
        .badge {
            display: inline-flex;
            align-items: center;
            padding: 2px 10px;
            border-radius: 999px;
            font-size: 11px;
            font-weight: 500;
        }
        .badge-male { background: #EFF6FF; color: #1D4ED8; }
        .badge-female { background: #FDF2F8; color: #BE185D; }
        
        /* Modal */
        .modal-backdrop {
            background: rgba(0, 0, 0, 0.4);
            backdrop-filter: blur(4px);
            opacity: 0;
            transition: opacity 0.3s ease;
        }
        .modal-wrapper.active .modal-backdrop { opacity: 1; }
        
        .modal-content {
            transform: scale(0.95) translateY(10px);
            opacity: 0;
            transition: all 0.3s cubic-bezier(0.2, 0.8, 0.2, 1);
        }
        .modal-wrapper.active .modal-content {
            transform: scale(1) translateY(0);
            opacity: 1;
        }
        
        /* Toast */
        .toast-enter {
            animation: toastIn 0.4s cubic-bezier(0.2, 0.8, 0.2, 1);
        }
        @keyframes toastIn {
            from { opacity: 0; transform: translateY(-16px) scale(0.96); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }
        .toast-exit {
            animation: toastOut 0.3s cubic-bezier(0.4, 0, 1, 1) forwards;
        }
        @keyframes toastOut {
            to { opacity: 0; transform: translateY(-10px) scale(0.96); }
        }
        
        /* Spinner */
        .spinner {
            border: 2px solid #E5E5E5;
            border-top-color: #111111;
            border-radius: 50%;
            animation: spin 0.8s linear infinite;
        }
        @keyframes spin { to { transform: rotate(360deg); } }
        
        /* Pagination */
        .page-btn {
            transition: all 0.2s ease;
        }
        .page-btn:hover:not(:disabled) {
            background: #F3F4F6;
            border-color: #D1D5DB;
        }
        .page-btn.active {
            background: #111111;
            color: white;
            border-color: #111111;
        }
        .page-btn:disabled {
            opacity: 0.4;
            cursor: not-allowed;
        }
        
        /* Empty State */
        .empty-state {
            background: linear-gradient(180deg, #FAFAFA 0%, #FFFFFF 100%);
        }
        
        /* Scrollbar */
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: transparent; }
        ::-webkit-scrollbar-thumb { background: #D4D4D4; border-radius: 3px; }
        ::-webkit-scrollbar-thumb:hover { background: #A3A3A3; }
    </style>
</head>
<body class="min-h-screen font-sans text-obsidian">
    <!-- Background Grid -->
    <div class="fixed inset-0 technical-grid pointer-events-none"></div>
    
    <!-- Toast Container -->
    <div id="toastContainer" class="fixed top-6 left-1/2 -translate-x-1/2 z-[100] flex flex-col items-center gap-3"></div>
    
    <!-- Header -->
    <header class="fixed top-0 left-0 right-0 z-50 bg-white/90 backdrop-blur-md border-b border-border/60">
        <div class="max-w-[1600px] mx-auto px-6 h-16 flex items-center justify-between">
            <!-- Logo -->
            <div class="flex items-center gap-3">
                <div class="w-9 h-9 bg-obsidian rounded-lg flex items-center justify-center shadow-sm">
                    <i data-lucide="graduation-cap" class="w-5 h-5 text-white"></i>
                </div>
                <span class="font-semibold text-sm tracking-tight">学生管理系统</span>
            </div>
            
            <!-- Navigation Tabs -->
            <nav class="flex items-center gap-1" id="mainNav">
                <button class="nav-tab active px-5 py-5 text-sm text-subtle flex items-center gap-2" data-tab="student">
                    <i data-lucide="users" class="w-4 h-4"></i>
                    <span>学生管理</span>
                </button>
                <button class="nav-tab px-5 py-5 text-sm text-subtle flex items-center gap-2" data-tab="course">
                    <i data-lucide="book-open" class="w-4 h-4"></i>
                    <span>课程管理</span>
                </button>
                <button class="nav-tab px-5 py-5 text-sm text-subtle flex items-center gap-2" data-tab="score">
                    <i data-lucide="bar-chart-3" class="w-4 h-4"></i>
                    <span>成绩管理</span>
                </button>
                <button class="nav-tab px-5 py-5 text-sm text-subtle flex items-center gap-2" data-tab="teacher">
                    <i data-lucide="user-cog" class="w-4 h-4"></i>
                    <span>教师管理</span>
                </button>
            </nav>
            
            <!-- User Info -->
            <div class="flex items-center gap-4">
                <div class="flex items-center gap-2 text-sm text-subtle">
                    <div class="w-8 h-8 rounded-full bg-canvas border border-border flex items-center justify-center">
                        <i data-lucide="user" class="w-4 h-4"></i>
                    </div>
                    <span>${sessionScope.loginUser.realName}</span>
                </div>
                <a href="${pageContext.request.contextPath}/logout" class="flex items-center gap-1.5 text-sm text-subtle hover:text-red-600 transition-colors">
                    <i data-lucide="log-out" class="w-4 h-4"></i>
                    <span>退出</span>
                </a>
            </div>
        </div>
    </header>
    
    <!-- Main Content -->
    <main class="pt-24 pb-12 px-6">
        <div class="max-w-[1400px] mx-auto">
            <!-- Tab Panels -->
            <div id="tabPanels">
                <!-- Student Panel -->
                <div class="tab-panel" id="studentPanel">
                    <div class="premium-card rounded-xl overflow-hidden">
                        <!-- Toolbar -->
                        <div class="p-5 border-b border-border/60 flex items-center justify-between flex-wrap gap-4">
                            <div class="flex items-center gap-3">
                                <div class="relative">
                                    <i data-lucide="search" class="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-subtle"></i>
                                    <input type="text" id="studentKeyword" placeholder="搜索学号/姓名/班级..." 
                                        class="input-field w-72 pl-10 pr-4 py-2.5 bg-canvas border border-border rounded-lg text-sm focus:outline-none">
                                </div>
                                <button onclick="loadStudents(1)" class="btn-outline px-4 py-2.5 rounded-lg text-sm font-medium flex items-center gap-2">
                                    <i data-lucide="search" class="w-4 h-4"></i>
                                    搜索
                                </button>
                            </div>
                            <button onclick="showStudentModal()" class="btn-obsidian px-5 py-2.5 rounded-lg text-sm font-medium flex items-center gap-2">
                                <i data-lucide="plus" class="w-4 h-4"></i>
                                新增学生
                            </button>
                        </div>
                        <!-- Table -->
                        <div class="overflow-x-auto">
                            <table class="data-table w-full">
                                <thead>
                                    <tr>
                                        <th class="px-5 py-4 text-left text-subtle">学号</th>
                                        <th class="px-5 py-4 text-left text-subtle">姓名</th>
                                        <th class="px-5 py-4 text-left text-subtle">性别</th>
                                        <th class="px-5 py-4 text-left text-subtle">年龄</th>
                                        <th class="px-5 py-4 text-left text-subtle">班级</th>
                                        <th class="px-5 py-4 text-left text-subtle">电话</th>
                                        <th class="px-5 py-4 text-left text-subtle">邮箱</th>
                                        <th class="px-5 py-4 text-right text-subtle">操作</th>
                                    </tr>
                                </thead>
                                <tbody id="studentTable"></tbody>
                            </table>
                        </div>
                        <!-- Pagination -->
                        <div id="studentPagination" class="p-5 border-t border-border/60"></div>
                    </div>
                </div>
                
                <!-- Course Panel -->
                <div class="tab-panel hidden" id="coursePanel">
                    <div class="premium-card rounded-xl overflow-hidden">
                        <div class="p-5 border-b border-border/60 flex items-center justify-between flex-wrap gap-4">
                            <div class="flex items-center gap-3">
                                <div class="relative">
                                    <i data-lucide="search" class="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-subtle"></i>
                                    <input type="text" id="courseKeyword" placeholder="搜索课程编号/名称..." 
                                        class="input-field w-72 pl-10 pr-4 py-2.5 bg-canvas border border-border rounded-lg text-sm focus:outline-none">
                                </div>
                                <button onclick="loadCourses(1)" class="btn-outline px-4 py-2.5 rounded-lg text-sm font-medium flex items-center gap-2">
                                    <i data-lucide="search" class="w-4 h-4"></i>
                                    搜索
                                </button>
                            </div>
                            <button onclick="showCourseModal()" class="btn-obsidian px-5 py-2.5 rounded-lg text-sm font-medium flex items-center gap-2">
                                <i data-lucide="plus" class="w-4 h-4"></i>
                                新增课程
                            </button>
                        </div>
                        <div class="overflow-x-auto">
                            <table class="data-table w-full">
                                <thead>
                                    <tr>
                                        <th class="px-5 py-4 text-left text-subtle">课程编号</th>
                                        <th class="px-5 py-4 text-left text-subtle">课程名称</th>
                                        <th class="px-5 py-4 text-left text-subtle">学分</th>
                                        <th class="px-5 py-4 text-left text-subtle">学时</th>
                                        <th class="px-5 py-4 text-left text-subtle">授课教师</th>
                                        <th class="px-5 py-4 text-right text-subtle">操作</th>
                                    </tr>
                                </thead>
                                <tbody id="courseTable"></tbody>
                            </table>
                        </div>
                        <div id="coursePagination" class="p-5 border-t border-border/60"></div>
                    </div>
                </div>
                
                <!-- Score Panel -->
                <div class="tab-panel hidden" id="scorePanel">
                    <div class="premium-card rounded-xl overflow-hidden">
                        <div class="p-5 border-b border-border/60 flex items-center justify-between flex-wrap gap-4">
                            <div class="flex items-center gap-3">
                                <div class="relative">
                                    <i data-lucide="search" class="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-subtle"></i>
                                    <input type="text" id="scoreKeyword" placeholder="搜索学生/课程..." 
                                        class="input-field w-72 pl-10 pr-4 py-2.5 bg-canvas border border-border rounded-lg text-sm focus:outline-none">
                                </div>
                                <button onclick="loadScores(1)" class="btn-outline px-4 py-2.5 rounded-lg text-sm font-medium flex items-center gap-2">
                                    <i data-lucide="search" class="w-4 h-4"></i>
                                    搜索
                                </button>
                            </div>
                            <button onclick="showScoreModal()" class="btn-obsidian px-5 py-2.5 rounded-lg text-sm font-medium flex items-center gap-2">
                                <i data-lucide="plus" class="w-4 h-4"></i>
                                录入成绩
                            </button>
                        </div>
                        <div class="overflow-x-auto">
                            <table class="data-table w-full">
                                <thead>
                                    <tr>
                                        <th class="px-5 py-4 text-left text-subtle">学号</th>
                                        <th class="px-5 py-4 text-left text-subtle">学生姓名</th>
                                        <th class="px-5 py-4 text-left text-subtle">课程名称</th>
                                        <th class="px-5 py-4 text-left text-subtle">成绩</th>
                                        <th class="px-5 py-4 text-left text-subtle">学期</th>
                                        <th class="px-5 py-4 text-right text-subtle">操作</th>
                                    </tr>
                                </thead>
                                <tbody id="scoreTable"></tbody>
                            </table>
                        </div>
                        <div id="scorePagination" class="p-5 border-t border-border/60"></div>
                    </div>
                </div>
                
                <!-- Teacher Panel -->
                <div class="tab-panel hidden" id="teacherPanel">
                    <div class="premium-card rounded-xl overflow-hidden">
                        <div class="p-5 border-b border-border/60 flex items-center justify-between flex-wrap gap-4">
                            <div class="flex items-center gap-3">
                                <div class="relative">
                                    <i data-lucide="search" class="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-subtle"></i>
                                    <input type="text" id="teacherKeyword" placeholder="搜索工号/姓名/院系..." 
                                        class="input-field w-72 pl-10 pr-4 py-2.5 bg-canvas border border-border rounded-lg text-sm focus:outline-none">
                                </div>
                                <button onclick="loadTeachers(1)" class="btn-outline px-4 py-2.5 rounded-lg text-sm font-medium flex items-center gap-2">
                                    <i data-lucide="search" class="w-4 h-4"></i>
                                    搜索
                                </button>
                            </div>
                            <button onclick="showTeacherModal()" class="btn-obsidian px-5 py-2.5 rounded-lg text-sm font-medium flex items-center gap-2">
                                <i data-lucide="plus" class="w-4 h-4"></i>
                                新增教师
                            </button>
                        </div>
                        <div class="overflow-x-auto">
                            <table class="data-table w-full">
                                <thead>
                                    <tr>
                                        <th class="px-5 py-4 text-left text-subtle">工号</th>
                                        <th class="px-5 py-4 text-left text-subtle">姓名</th>
                                        <th class="px-5 py-4 text-left text-subtle">性别</th>
                                        <th class="px-5 py-4 text-left text-subtle">职称</th>
                                        <th class="px-5 py-4 text-left text-subtle">院系</th>
                                        <th class="px-5 py-4 text-left text-subtle">电话</th>
                                        <th class="px-5 py-4 text-right text-subtle">操作</th>
                                    </tr>
                                </thead>
                                <tbody id="teacherTable"></tbody>
                            </table>
                        </div>
                        <div id="teacherPagination" class="p-5 border-t border-border/60"></div>
                    </div>
                </div>
            </div>
        </div>
    </main>
    
    <!-- Student Modal -->
    <div id="studentModal" class="modal-wrapper fixed inset-0 z-[90] hidden">
        <div class="modal-backdrop absolute inset-0" onclick="closeModal('studentModal')"></div>
        <div class="absolute inset-0 flex items-center justify-center p-4 pointer-events-none">
            <div class="modal-content bg-white rounded-2xl shadow-2xl w-full max-w-lg pointer-events-auto">
                <div class="flex items-center justify-between p-6 border-b border-border/60">
                    <h3 class="text-lg font-semibold" id="studentModalTitle">新增学生</h3>
                    <button onclick="closeModal('studentModal')" class="w-8 h-8 rounded-lg hover:bg-canvas flex items-center justify-center transition-colors">
                        <i data-lucide="x" class="w-5 h-5 text-subtle"></i>
                    </button>
                </div>
                <div class="p-6">
                    <form id="studentForm">
                        <input type="hidden" id="studentEditMode" value="add">
                        <div class="space-y-5">
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">
                                    学号 <span class="text-red-500">*</span>
                                </label>
                                <input type="text" id="studentId" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">
                                    姓名 <span class="text-red-500">*</span>
                                </label>
                                <input type="text" id="studentName" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                            </div>
                            <div class="grid grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-sm font-medium text-charcoal mb-2">
                                        性别 <span class="text-red-500">*</span>
                                    </label>
                                    <select id="studentGender" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                                        <option value="M">男</option>
                                        <option value="F">女</option>
                                    </select>
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-charcoal mb-2">年龄</label>
                                    <input type="number" id="studentAge" min="1" max="100" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none">
                                </div>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">
                                    班级 <span class="text-red-500">*</span>
                                </label>
                                <input type="text" id="studentClass" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">电话</label>
                                <input type="text" id="studentPhone" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">邮箱</label>
                                <input type="email" id="studentEmail" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none">
                            </div>
                        </div>
                    </form>
                </div>
                <div class="flex items-center justify-end gap-3 p-6 border-t border-border/60">
                    <button onclick="closeModal('studentModal')" class="btn-outline px-5 py-2.5 rounded-lg text-sm font-medium">取消</button>
                    <button onclick="saveStudent()" class="btn-obsidian px-5 py-2.5 rounded-lg text-sm font-medium">保存</button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Course Modal -->
    <div id="courseModal" class="modal-wrapper fixed inset-0 z-[90] hidden">
        <div class="modal-backdrop absolute inset-0" onclick="closeModal('courseModal')"></div>
        <div class="absolute inset-0 flex items-center justify-center p-4 pointer-events-none">
            <div class="modal-content bg-white rounded-2xl shadow-2xl w-full max-w-lg pointer-events-auto">
                <div class="flex items-center justify-between p-6 border-b border-border/60">
                    <h3 class="text-lg font-semibold" id="courseModalTitle">新增课程</h3>
                    <button onclick="closeModal('courseModal')" class="w-8 h-8 rounded-lg hover:bg-canvas flex items-center justify-center transition-colors">
                        <i data-lucide="x" class="w-5 h-5 text-subtle"></i>
                    </button>
                </div>
                <div class="p-6">
                    <form id="courseForm">
                        <input type="hidden" id="courseEditMode" value="add">
                        <div class="space-y-5">
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">
                                    课程编号 <span class="text-red-500">*</span>
                                </label>
                                <input type="text" id="courseId" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">
                                    课程名称 <span class="text-red-500">*</span>
                                </label>
                                <input type="text" id="courseName" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                            </div>
                            <div class="grid grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-sm font-medium text-charcoal mb-2">
                                        学分 <span class="text-red-500">*</span>
                                    </label>
                                    <input type="number" id="courseCredit" step="0.5" min="0" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-charcoal mb-2">
                                        学时 <span class="text-red-500">*</span>
                                    </label>
                                    <input type="number" id="courseHours" min="1" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                                </div>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">授课教师</label>
                                <select id="courseTeacher" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none">
                                    <option value="">-- 请选择 --</option>
                                </select>
                            </div>
                        </div>
                    </form>
                </div>
                <div class="flex items-center justify-end gap-3 p-6 border-t border-border/60">
                    <button onclick="closeModal('courseModal')" class="btn-outline px-5 py-2.5 rounded-lg text-sm font-medium">取消</button>
                    <button onclick="saveCourse()" class="btn-obsidian px-5 py-2.5 rounded-lg text-sm font-medium">保存</button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Score Modal -->
    <div id="scoreModal" class="modal-wrapper fixed inset-0 z-[90] hidden">
        <div class="modal-backdrop absolute inset-0" onclick="closeModal('scoreModal')"></div>
        <div class="absolute inset-0 flex items-center justify-center p-4 pointer-events-none">
            <div class="modal-content bg-white rounded-2xl shadow-2xl w-full max-w-lg pointer-events-auto">
                <div class="flex items-center justify-between p-6 border-b border-border/60">
                    <h3 class="text-lg font-semibold" id="scoreModalTitle">录入成绩</h3>
                    <button onclick="closeModal('scoreModal')" class="w-8 h-8 rounded-lg hover:bg-canvas flex items-center justify-center transition-colors">
                        <i data-lucide="x" class="w-5 h-5 text-subtle"></i>
                    </button>
                </div>
                <div class="p-6">
                    <form id="scoreForm">
                        <input type="hidden" id="scoreEditMode" value="add">
                        <input type="hidden" id="scoreRecordId">
                        <div class="space-y-5">
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">
                                    学生 <span class="text-red-500">*</span>
                                </label>
                                <select id="scoreStudent" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                                    <option value="">-- 请选择 --</option>
                                </select>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">
                                    课程 <span class="text-red-500">*</span>
                                </label>
                                <select id="scoreCourse" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                                    <option value="">-- 请选择 --</option>
                                </select>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">
                                    成绩 <span class="text-red-500">*</span>
                                </label>
                                <input type="number" id="scoreValue" step="0.5" min="0" max="100" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">
                                    学期 <span class="text-red-500">*</span>
                                </label>
                                <input type="text" id="scoreSemester" placeholder="例如: 2024-2025-1" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                            </div>
                        </div>
                    </form>
                </div>
                <div class="flex items-center justify-end gap-3 p-6 border-t border-border/60">
                    <button onclick="closeModal('scoreModal')" class="btn-outline px-5 py-2.5 rounded-lg text-sm font-medium">取消</button>
                    <button onclick="saveScore()" class="btn-obsidian px-5 py-2.5 rounded-lg text-sm font-medium">保存</button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Teacher Modal -->
    <div id="teacherModal" class="modal-wrapper fixed inset-0 z-[90] hidden">
        <div class="modal-backdrop absolute inset-0" onclick="closeModal('teacherModal')"></div>
        <div class="absolute inset-0 flex items-center justify-center p-4 pointer-events-none">
            <div class="modal-content bg-white rounded-2xl shadow-2xl w-full max-w-lg pointer-events-auto">
                <div class="flex items-center justify-between p-6 border-b border-border/60">
                    <h3 class="text-lg font-semibold" id="teacherModalTitle">新增教师</h3>
                    <button onclick="closeModal('teacherModal')" class="w-8 h-8 rounded-lg hover:bg-canvas flex items-center justify-center transition-colors">
                        <i data-lucide="x" class="w-5 h-5 text-subtle"></i>
                    </button>
                </div>
                <div class="p-6">
                    <form id="teacherForm">
                        <input type="hidden" id="teacherEditMode" value="add">
                        <div class="space-y-5">
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">
                                    工号 <span class="text-red-500">*</span>
                                </label>
                                <input type="text" id="teacherId" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">
                                    姓名 <span class="text-red-500">*</span>
                                </label>
                                <input type="text" id="teacherName" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                            </div>
                            <div class="grid grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-sm font-medium text-charcoal mb-2">
                                        性别 <span class="text-red-500">*</span>
                                    </label>
                                    <select id="teacherGender" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                                        <option value="M">男</option>
                                        <option value="F">女</option>
                                    </select>
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-charcoal mb-2">职称</label>
                                    <input type="text" id="teacherTitle" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none">
                                </div>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">
                                    院系 <span class="text-red-500">*</span>
                                </label>
                                <input type="text" id="teacherDepartment" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none" required>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-charcoal mb-2">电话</label>
                                <input type="text" id="teacherPhone" class="input-field w-full px-4 py-3 bg-canvas border border-border rounded-lg text-sm focus:outline-none">
                            </div>
                        </div>
                    </form>
                </div>
                <div class="flex items-center justify-end gap-3 p-6 border-t border-border/60">
                    <button onclick="closeModal('teacherModal')" class="btn-outline px-5 py-2.5 rounded-lg text-sm font-medium">取消</button>
                    <button onclick="saveTeacher()" class="btn-obsidian px-5 py-2.5 rounded-lg text-sm font-medium">保存</button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Confirm Modal -->
    <div id="confirmModal" class="modal-wrapper fixed inset-0 z-[90] hidden">
        <div class="modal-backdrop absolute inset-0" onclick="closeModal('confirmModal')"></div>
        <div class="absolute inset-0 flex items-center justify-center p-4 pointer-events-none">
            <div class="modal-content bg-white rounded-2xl shadow-2xl w-full max-w-sm pointer-events-auto">
                <div class="p-6">
                    <div class="w-12 h-12 rounded-full bg-red-50 flex items-center justify-center mx-auto mb-4">
                        <i data-lucide="alert-triangle" class="w-6 h-6 text-red-500"></i>
                    </div>
                    <h3 class="text-lg font-semibold text-center mb-2">确认删除</h3>
                    <p id="confirmMessage" class="text-sm text-subtle text-center">确定要删除吗？此操作不可撤销。</p>
                </div>
                <div class="flex items-center justify-center gap-3 p-6 border-t border-border/60">
                    <button onclick="closeModal('confirmModal')" class="btn-outline px-5 py-2.5 rounded-lg text-sm font-medium flex-1">取消</button>
                    <button id="confirmBtn" class="btn-danger px-5 py-2.5 rounded-lg text-sm font-medium flex-1">删除</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        lucide.createIcons();
        
        var ctx = '${pageContext.request.contextPath}';
        var currentPage = { student: 1, course: 1, score: 1, teacher: 1 };
        
        // Tab Navigation
        document.querySelectorAll('.nav-tab').forEach(function(tab) {
            tab.addEventListener('click', function() {
                var target = this.dataset.tab;
                
                document.querySelectorAll('.nav-tab').forEach(function(t) { t.classList.remove('active'); });
                this.classList.add('active');
                
                document.querySelectorAll('.tab-panel').forEach(function(p) { p.classList.add('hidden'); });
                document.getElementById(target + 'Panel').classList.remove('hidden');
                
                if (target === 'student') loadStudents(currentPage.student);
                else if (target === 'course') loadCourses(currentPage.course);
                else if (target === 'score') loadScores(currentPage.score);
                else if (target === 'teacher') loadTeachers(currentPage.teacher);
            });
        });
        
        // Search on Enter
        ['studentKeyword', 'courseKeyword', 'scoreKeyword', 'teacherKeyword'].forEach(function(id) {
            document.getElementById(id).addEventListener('keypress', function(e) {
                if (e.key === 'Enter') {
                    e.preventDefault();
                    var type = id.replace('Keyword', '');
                    if (type === 'student') loadStudents(1);
                    else if (type === 'course') loadCourses(1);
                    else if (type === 'score') loadScores(1);
                    else if (type === 'teacher') loadTeachers(1);
                }
            });
        });
        
        // Toast
        function showToast(message, type) {
            var container = document.getElementById('toastContainer');
            var toast = document.createElement('div');
            var isSuccess = type === 'success';
            
            toast.className = 'toast-enter flex items-center gap-3 px-5 py-3.5 rounded-xl shadow-xl ' +
                (isSuccess ? 'bg-obsidian text-white' : 'bg-white border border-red-200 text-red-700');
            
            toast.innerHTML = 
                '<span class="flex items-center justify-center w-5 h-5 rounded-full ' + 
                (isSuccess ? 'bg-white/20' : 'bg-red-100') + '">' +
                    '<i data-lucide="' + (isSuccess ? 'check' : 'x') + '" class="w-3 h-3"></i>' +
                '</span>' +
                '<span class="text-sm font-medium">' + message + '</span>';
            
            container.appendChild(toast);
            lucide.createIcons();
            
            setTimeout(function() {
                toast.classList.remove('toast-enter');
                toast.classList.add('toast-exit');
                setTimeout(function() { toast.remove(); }, 300);
            }, 3000);
        }
        
        // Modal
        function openModal(id) {
            var modal = document.getElementById(id);
            modal.classList.remove('hidden');
            setTimeout(function() {
                modal.classList.add('active');
            }, 10);
            lucide.createIcons();
        }
        
        function closeModal(id) {
            var modal = document.getElementById(id);
            modal.classList.remove('active');
            setTimeout(function() { modal.classList.add('hidden'); }, 300);
        }
        
        // AJAX
        function ajax(method, url, data, callback) {
            var xhr = new XMLHttpRequest();
            xhr.open(method, ctx + url, true);
            xhr.setRequestHeader('Content-Type', 'application/json');
            xhr.setRequestHeader('Accept', 'application/json');
            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4) {
                    if (xhr.status === 200) {
                        try { callback(JSON.parse(xhr.responseText)); }
                        catch(e) { callback({ code: 500, message: '响应解析错误' }); }
                    } else if (xhr.status === 401) {
                        window.location.href = ctx + '/login';
                    } else {
                        callback({ code: xhr.status, message: '请求失败' });
                    }
                }
            };
            xhr.send(data ? JSON.stringify(data) : null);
        }
        
        // Pagination
        function renderPagination(containerId, pageData, loadFunc) {
            var container = document.getElementById(containerId);
            if (pageData.total === 0) { container.innerHTML = ''; return; }
            
            var html = '<div class="flex items-center justify-between">' +
                '<span class="text-sm text-subtle">共 <span class="font-medium text-obsidian">' + pageData.total + '</span> 条记录</span>' +
                '<div class="flex items-center gap-1">';
            
            if (pageData.pageNum > 1) {
                html += '<button onclick="' + loadFunc + '(' + (pageData.pageNum - 1) + ')" class="page-btn px-3 py-2 border border-border rounded-lg text-sm">' +
                    '<i data-lucide="chevron-left" class="w-4 h-4"></i></button>';
            }
            
            for (var i = 1; i <= pageData.pages; i++) {
                if (i <= 2 || i > pageData.pages - 1 || Math.abs(i - pageData.pageNum) <= 1) {
                    if (i === pageData.pageNum) {
                        html += '<button class="page-btn active px-3.5 py-2 border border-obsidian rounded-lg text-sm font-medium">' + i + '</button>';
                    } else {
                        html += '<button onclick="' + loadFunc + '(' + i + ')" class="page-btn px-3.5 py-2 border border-border rounded-lg text-sm">' + i + '</button>';
                    }
                } else if (i === 3 && pageData.pageNum > 4 || i === pageData.pages - 1 && pageData.pageNum < pageData.pages - 3) {
                    html += '<span class="px-2 text-subtle">...</span>';
                }
            }
            
            if (pageData.pageNum < pageData.pages) {
                html += '<button onclick="' + loadFunc + '(' + (pageData.pageNum + 1) + ')" class="page-btn px-3 py-2 border border-border rounded-lg text-sm">' +
                    '<i data-lucide="chevron-right" class="w-4 h-4"></i></button>';
            }
            
            html += '</div></div>';
            container.innerHTML = html;
            lucide.createIcons();
        }
        
        // Gender Badge
        function genderBadge(gender) {
            if (gender === 'M') return '<span class="badge badge-male">男</span>';
            if (gender === 'F') return '<span class="badge badge-female">女</span>';
            return gender || '-';
        }
        
        // Loading & Empty
        function renderLoading(cols) {
            return '<tr><td colspan="' + cols + '" class="py-16 text-center">' +
                '<div class="spinner w-8 h-8 mx-auto"></div>' +
                '</td></tr>';
        }
        
        function renderEmpty(cols) {
            return '<tr><td colspan="' + cols + '" class="py-16 text-center empty-state">' +
                '<div class="w-16 h-16 mx-auto mb-4 rounded-full bg-canvas flex items-center justify-center">' +
                    '<i data-lucide="inbox" class="w-8 h-8 text-subtle/40"></i>' +
                '</div>' +
                '<p class="text-sm text-subtle">暂无数据</p>' +
                '</td></tr>';
        }
        
        // Action Buttons
        function actionBtns(editFunc, deleteFunc) {
            return '<div class="flex items-center justify-end gap-2">' +
                '<button onclick="' + editFunc + '" class="btn-icon w-8 h-8 rounded-lg bg-canvas border border-border flex items-center justify-center hover:border-obsidian">' +
                    '<i data-lucide="pencil" class="w-4 h-4 text-subtle"></i>' +
                '</button>' +
                '<button onclick="' + deleteFunc + '" class="btn-icon w-8 h-8 rounded-lg bg-red-50 border border-red-200 flex items-center justify-center hover:bg-red-100">' +
                    '<i data-lucide="trash-2" class="w-4 h-4 text-red-500"></i>' +
                '</button>' +
            '</div>';
        }
        
        // ==================== 学生管理 ====================
        function loadStudents(page) {
            currentPage.student = page;
            var keyword = document.getElementById('studentKeyword').value;
            var tbody = document.getElementById('studentTable');
            tbody.innerHTML = renderLoading(8);
            
            ajax('GET', '/api/student/list?pageNum=' + page + '&pageSize=10&keyword=' + encodeURIComponent(keyword), null, function(res) {
                if (res.code === 200) {
                    var data = res.data;
                    if (data.list.length === 0) {
                        tbody.innerHTML = renderEmpty(8);
                    } else {
                        var html = '';
                        data.list.forEach(function(s) {
                            html += '<tr class="border-b border-border/40 last:border-0">' +
                                '<td class="px-5 py-4 font-mono text-sm">' + s.studentId + '</td>' +
                                '<td class="px-5 py-4 text-sm font-medium">' + s.name + '</td>' +
                                '<td class="px-5 py-4">' + genderBadge(s.gender) + '</td>' +
                                '<td class="px-5 py-4 text-sm text-subtle">' + (s.age || '-') + '</td>' +
                                '<td class="px-5 py-4 text-sm">' + s.className + '</td>' +
                                '<td class="px-5 py-4 text-sm text-subtle">' + (s.phone || '-') + '</td>' +
                                '<td class="px-5 py-4 text-sm text-subtle">' + (s.email || '-') + '</td>' +
                                '<td class="px-5 py-4">' + actionBtns("editStudent('" + s.studentId + "')", "deleteStudent('" + s.studentId + "')") + '</td>' +
                            '</tr>';
                        });
                        tbody.innerHTML = html;
                    }
                    renderPagination('studentPagination', data, 'loadStudents');
                    lucide.createIcons();
                } else {
                    showToast(res.message, 'error');
                }
            });
        }
        
        function showStudentModal(data) {
            document.getElementById('studentForm').reset();
            document.getElementById('studentEditMode').value = data ? 'edit' : 'add';
            document.getElementById('studentModalTitle').textContent = data ? '编辑学生' : '新增学生';
            document.getElementById('studentId').readOnly = !!data;
            
            if (data) {
                document.getElementById('studentId').value = data.studentId;
                document.getElementById('studentName').value = data.name;
                document.getElementById('studentGender').value = data.gender;
                document.getElementById('studentAge').value = data.age || '';
                document.getElementById('studentClass').value = data.className;
                document.getElementById('studentPhone').value = data.phone || '';
                document.getElementById('studentEmail').value = data.email || '';
            }
            openModal('studentModal');
        }
        
        function editStudent(id) {
            ajax('GET', '/api/student/' + id, null, function(res) {
                if (res.code === 200) showStudentModal(res.data);
                else showToast(res.message, 'error');
            });
        }
        
        function saveStudent() {
            var mode = document.getElementById('studentEditMode').value;
            var data = {
                studentId: document.getElementById('studentId').value,
                name: document.getElementById('studentName').value,
                gender: document.getElementById('studentGender').value,
                age: document.getElementById('studentAge').value || null,
                className: document.getElementById('studentClass').value,
                phone: document.getElementById('studentPhone').value || null,
                email: document.getElementById('studentEmail').value || null
            };
            
            if (!data.studentId || !data.name || !data.className) {
                showToast('请填写必填项', 'error');
                return;
            }
            
            ajax(mode === 'add' ? 'POST' : 'PUT', '/api/student', data, function(res) {
                if (res.code === 200) {
                    closeModal('studentModal');
                    showToast('保存成功', 'success');
                    loadStudents(currentPage.student);
                } else {
                    showToast(res.message, 'error');
                }
            });
        }
        
        function deleteStudent(id) {
            document.getElementById('confirmMessage').textContent = '确定要删除学号为 ' + id + ' 的学生吗？';
            document.getElementById('confirmBtn').onclick = function() {
                ajax('DELETE', '/api/student/' + id, null, function(res) {
                    closeModal('confirmModal');
                    if (res.code === 200) {
                        showToast('删除成功', 'success');
                        loadStudents(currentPage.student);
                    } else {
                        showToast(res.message, 'error');
                    }
                });
            };
            openModal('confirmModal');
        }
        
        // ==================== 课程管理 ====================
        function loadCourses(page) {
            currentPage.course = page;
            var keyword = document.getElementById('courseKeyword').value;
            var tbody = document.getElementById('courseTable');
            tbody.innerHTML = renderLoading(6);
            
            ajax('GET', '/api/course/list?pageNum=' + page + '&pageSize=10&keyword=' + encodeURIComponent(keyword), null, function(res) {
                if (res.code === 200) {
                    var data = res.data;
                    if (data.list.length === 0) {
                        tbody.innerHTML = renderEmpty(6);
                    } else {
                        var html = '';
                        data.list.forEach(function(c) {
                            html += '<tr class="border-b border-border/40 last:border-0">' +
                                '<td class="px-5 py-4 font-mono text-sm">' + c.courseId + '</td>' +
                                '<td class="px-5 py-4 text-sm font-medium">' + c.courseName + '</td>' +
                                '<td class="px-5 py-4 text-sm">' + c.credit + '</td>' +
                                '<td class="px-5 py-4 text-sm">' + c.hours + '</td>' +
                                '<td class="px-5 py-4 text-sm text-subtle">' + (c.teacherName || '-') + '</td>' +
                                '<td class="px-5 py-4">' + actionBtns("editCourse('" + c.courseId + "')", "deleteCourse('" + c.courseId + "')") + '</td>' +
                            '</tr>';
                        });
                        tbody.innerHTML = html;
                    }
                    renderPagination('coursePagination', data, 'loadCourses');
                    lucide.createIcons();
                } else {
                    showToast(res.message, 'error');
                }
            });
        }
        
        function showCourseModal(data) {
            document.getElementById('courseForm').reset();
            document.getElementById('courseEditMode').value = data ? 'edit' : 'add';
            document.getElementById('courseModalTitle').textContent = data ? '编辑课程' : '新增课程';
            document.getElementById('courseId').readOnly = !!data;
            
            ajax('GET', '/api/teacher/all', null, function(res) {
                var select = document.getElementById('courseTeacher');
                select.innerHTML = '<option value="">-- 请选择 --</option>';
                if (res.code === 200) {
                    res.data.forEach(function(t) {
                        select.innerHTML += '<option value="' + t.teacherId + '">' + t.name + ' (' + t.teacherId + ')</option>';
                    });
                }
                if (data) {
                    document.getElementById('courseId').value = data.courseId;
                    document.getElementById('courseName').value = data.courseName;
                    document.getElementById('courseCredit').value = data.credit;
                    document.getElementById('courseHours').value = data.hours;
                    select.value = data.teacherId || '';
                }
            });
            openModal('courseModal');
        }
        
        function editCourse(id) {
            ajax('GET', '/api/course/' + id, null, function(res) {
                if (res.code === 200) showCourseModal(res.data);
                else showToast(res.message, 'error');
            });
        }
        
        function saveCourse() {
            var mode = document.getElementById('courseEditMode').value;
            var data = {
                courseId: document.getElementById('courseId').value,
                courseName: document.getElementById('courseName').value,
                credit: parseFloat(document.getElementById('courseCredit').value),
                hours: parseInt(document.getElementById('courseHours').value),
                teacherId: document.getElementById('courseTeacher').value || null
            };
            
            if (!data.courseId || !data.courseName) {
                showToast('请填写必填项', 'error');
                return;
            }
            
            ajax(mode === 'add' ? 'POST' : 'PUT', '/api/course', data, function(res) {
                if (res.code === 200) {
                    closeModal('courseModal');
                    showToast('保存成功', 'success');
                    loadCourses(currentPage.course);
                } else {
                    showToast(res.message, 'error');
                }
            });
        }
        
        function deleteCourse(id) {
            document.getElementById('confirmMessage').textContent = '确定要删除课程 ' + id + ' 吗？';
            document.getElementById('confirmBtn').onclick = function() {
                ajax('DELETE', '/api/course/' + id, null, function(res) {
                    closeModal('confirmModal');
                    if (res.code === 200) {
                        showToast('删除成功', 'success');
                        loadCourses(currentPage.course);
                    } else {
                        showToast(res.message, 'error');
                    }
                });
            };
            openModal('confirmModal');
        }
        
        // ==================== 成绩管理 ====================
        function loadScores(page) {
            currentPage.score = page;
            var keyword = document.getElementById('scoreKeyword').value;
            var tbody = document.getElementById('scoreTable');
            tbody.innerHTML = renderLoading(6);
            
            ajax('GET', '/api/score/list?pageNum=' + page + '&pageSize=10&keyword=' + encodeURIComponent(keyword), null, function(res) {
                if (res.code === 200) {
                    var data = res.data;
                    if (data.list.length === 0) {
                        tbody.innerHTML = renderEmpty(6);
                    } else {
                        var html = '';
                        data.list.forEach(function(s) {
                            var scoreClass = s.score >= 90 ? 'text-emerald-600' : s.score >= 60 ? 'text-obsidian' : 'text-red-500';
                            html += '<tr class="border-b border-border/40 last:border-0">' +
                                '<td class="px-5 py-4 font-mono text-sm">' + s.studentId + '</td>' +
                                '<td class="px-5 py-4 text-sm font-medium">' + (s.studentName || '-') + '</td>' +
                                '<td class="px-5 py-4 text-sm">' + (s.courseName || '-') + '</td>' +
                                '<td class="px-5 py-4 text-sm font-bold ' + scoreClass + '">' + s.score + '</td>' +
                                '<td class="px-5 py-4 text-sm text-subtle font-mono">' + s.semester + '</td>' +
                                '<td class="px-5 py-4">' + actionBtns("editScore(" + s.id + ")", "deleteScore(" + s.id + ")") + '</td>' +
                            '</tr>';
                        });
                        tbody.innerHTML = html;
                    }
                    renderPagination('scorePagination', data, 'loadScores');
                    lucide.createIcons();
                } else {
                    showToast(res.message, 'error');
                }
            });
        }
        
        function showScoreModal(data) {
            document.getElementById('scoreForm').reset();
            document.getElementById('scoreEditMode').value = data ? 'edit' : 'add';
            document.getElementById('scoreModalTitle').textContent = data ? '编辑成绩' : '录入成绩';
            document.getElementById('scoreRecordId').value = data ? data.id : '';
            
            var studentSelect = document.getElementById('scoreStudent');
            var courseSelect = document.getElementById('scoreCourse');
            studentSelect.innerHTML = '<option value="">-- 请选择 --</option>';
            courseSelect.innerHTML = '<option value="">-- 请选择 --</option>';
            
            ajax('GET', '/api/student/all', null, function(res) {
                if (res.code === 200) {
                    res.data.forEach(function(s) {
                        studentSelect.innerHTML += '<option value="' + s.studentId + '">' + s.name + ' (' + s.studentId + ')</option>';
                    });
                    if (data) studentSelect.value = data.studentId;
                }
            });
            
            ajax('GET', '/api/course/all', null, function(res) {
                if (res.code === 200) {
                    res.data.forEach(function(c) {
                        courseSelect.innerHTML += '<option value="' + c.courseId + '">' + c.courseName + '</option>';
                    });
                    if (data) courseSelect.value = data.courseId;
                }
            });
            
            if (data) {
                document.getElementById('scoreValue').value = data.score;
                document.getElementById('scoreSemester').value = data.semester;
            }
            openModal('scoreModal');
        }
        
        function editScore(id) {
            ajax('GET', '/api/score/' + id, null, function(res) {
                if (res.code === 200) showScoreModal(res.data);
                else showToast(res.message, 'error');
            });
        }
        
        function saveScore() {
            var mode = document.getElementById('scoreEditMode').value;
            var data = {
                studentId: document.getElementById('scoreStudent').value,
                courseId: document.getElementById('scoreCourse').value,
                score: parseFloat(document.getElementById('scoreValue').value),
                semester: document.getElementById('scoreSemester').value
            };
            
            if (mode === 'edit') data.id = parseInt(document.getElementById('scoreRecordId').value);
            
            if (!data.studentId || !data.courseId || !data.semester) {
                showToast('请填写必填项', 'error');
                return;
            }
            
            ajax(mode === 'add' ? 'POST' : 'PUT', '/api/score', data, function(res) {
                if (res.code === 200) {
                    closeModal('scoreModal');
                    showToast('保存成功', 'success');
                    loadScores(currentPage.score);
                } else {
                    showToast(res.message, 'error');
                }
            });
        }
        
        function deleteScore(id) {
            document.getElementById('confirmMessage').textContent = '确定要删除该成绩记录吗？';
            document.getElementById('confirmBtn').onclick = function() {
                ajax('DELETE', '/api/score/' + id, null, function(res) {
                    closeModal('confirmModal');
                    if (res.code === 200) {
                        showToast('删除成功', 'success');
                        loadScores(currentPage.score);
                    } else {
                        showToast(res.message, 'error');
                    }
                });
            };
            openModal('confirmModal');
        }
        
        // ==================== 教师管理 ====================
        function loadTeachers(page) {
            currentPage.teacher = page;
            var keyword = document.getElementById('teacherKeyword').value;
            var tbody = document.getElementById('teacherTable');
            tbody.innerHTML = renderLoading(7);
            
            ajax('GET', '/api/teacher/list?pageNum=' + page + '&pageSize=10&keyword=' + encodeURIComponent(keyword), null, function(res) {
                if (res.code === 200) {
                    var data = res.data;
                    if (data.list.length === 0) {
                        tbody.innerHTML = renderEmpty(7);
                    } else {
                        var html = '';
                        data.list.forEach(function(t) {
                            html += '<tr class="border-b border-border/40 last:border-0">' +
                                '<td class="px-5 py-4 font-mono text-sm">' + t.teacherId + '</td>' +
                                '<td class="px-5 py-4 text-sm font-medium">' + t.name + '</td>' +
                                '<td class="px-5 py-4">' + genderBadge(t.gender) + '</td>' +
                                '<td class="px-5 py-4 text-sm text-subtle">' + (t.title || '-') + '</td>' +
                                '<td class="px-5 py-4 text-sm">' + t.department + '</td>' +
                                '<td class="px-5 py-4 text-sm text-subtle">' + (t.phone || '-') + '</td>' +
                                '<td class="px-5 py-4">' + actionBtns("editTeacher('" + t.teacherId + "')", "deleteTeacher('" + t.teacherId + "')") + '</td>' +
                            '</tr>';
                        });
                        tbody.innerHTML = html;
                    }
                    renderPagination('teacherPagination', data, 'loadTeachers');
                    lucide.createIcons();
                } else {
                    showToast(res.message, 'error');
                }
            });
        }
        
        function showTeacherModal(data) {
            document.getElementById('teacherForm').reset();
            document.getElementById('teacherEditMode').value = data ? 'edit' : 'add';
            document.getElementById('teacherModalTitle').textContent = data ? '编辑教师' : '新增教师';
            document.getElementById('teacherId').readOnly = !!data;
            
            if (data) {
                document.getElementById('teacherId').value = data.teacherId;
                document.getElementById('teacherName').value = data.name;
                document.getElementById('teacherGender').value = data.gender;
                document.getElementById('teacherTitle').value = data.title || '';
                document.getElementById('teacherDepartment').value = data.department;
                document.getElementById('teacherPhone').value = data.phone || '';
            }
            openModal('teacherModal');
        }
        
        function editTeacher(id) {
            ajax('GET', '/api/teacher/' + id, null, function(res) {
                if (res.code === 200) showTeacherModal(res.data);
                else showToast(res.message, 'error');
            });
        }
        
        function saveTeacher() {
            var mode = document.getElementById('teacherEditMode').value;
            var data = {
                teacherId: document.getElementById('teacherId').value,
                name: document.getElementById('teacherName').value,
                gender: document.getElementById('teacherGender').value,
                title: document.getElementById('teacherTitle').value || null,
                department: document.getElementById('teacherDepartment').value,
                phone: document.getElementById('teacherPhone').value || null
            };
            
            if (!data.teacherId || !data.name || !data.department) {
                showToast('请填写必填项', 'error');
                return;
            }
            
            ajax(mode === 'add' ? 'POST' : 'PUT', '/api/teacher', data, function(res) {
                if (res.code === 200) {
                    closeModal('teacherModal');
                    showToast('保存成功', 'success');
                    loadTeachers(currentPage.teacher);
                } else {
                    showToast(res.message, 'error');
                }
            });
        }
        
        function deleteTeacher(id) {
            document.getElementById('confirmMessage').textContent = '确定要删除工号为 ' + id + ' 的教师吗？';
            document.getElementById('confirmBtn').onclick = function() {
                ajax('DELETE', '/api/teacher/' + id, null, function(res) {
                    closeModal('confirmModal');
                    if (res.code === 200) {
                        showToast('删除成功', 'success');
                        loadTeachers(currentPage.teacher);
                    } else {
                        showToast(res.message, 'error');
                    }
                });
            };
            openModal('confirmModal');
        }
        
        // Init
        document.addEventListener('DOMContentLoaded', function() {
            loadStudents(1);
        });
    </script>
</body>
</html>
