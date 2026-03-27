<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>登录 | 学生管理系统</title>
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
            background-size: 40px 40px;
            background-image:
                linear-gradient(to right, rgba(0, 0, 0, 0.03) 1px, transparent 1px),
                linear-gradient(to bottom, rgba(0, 0, 0, 0.03) 1px, transparent 1px);
        }
        .login-card {
            background: #FFFFFF;
            border: 1px solid #E5E5E5;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05), 0 20px 25px -5px rgba(0, 0, 0, 0.08);
            transition: all 0.4s cubic-bezier(0.2, 0.8, 0.2, 1);
        }
        .login-card:hover {
            box-shadow: 0 8px 12px -2px rgba(0, 0, 0, 0.06), 0 25px 50px -12px rgba(0, 0, 0, 0.12);
            transform: translateY(-2px);
        }
        .input-field {
            transition: all 0.3s cubic-bezier(0.2, 0.8, 0.2, 1);
        }
        .input-field:focus {
            border-color: #111111;
            box-shadow: 0 0 0 3px rgba(17, 17, 17, 0.08);
        }
        .btn-primary {
            background: #111111;
            transition: all 0.3s cubic-bezier(0.2, 0.8, 0.2, 1);
        }
        .btn-primary:hover {
            background: #252525;
            transform: translateY(-1px);
            box-shadow: 0 10px 20px -5px rgba(17, 17, 17, 0.3);
        }
        .btn-primary:active {
            transform: translateY(0);
        }
        .btn-primary:disabled {
            background: #9ca3af;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }
        @keyframes shimmer {
            100% { transform: translateX(100%); }
        }
        .shimmer-layer {
            transform: translateX(-100%);
        }
        .group:hover .shimmer-layer {
            animation: shimmer 1.5s cubic-bezier(0.4, 0, 0.2, 1);
        }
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
        .spinner {
            border: 2px solid transparent;
            border-top-color: currentColor;
            border-radius: 50%;
            animation: spin 0.8s linear infinite;
        }
        @keyframes spin {
            to { transform: rotate(360deg); }
        }
        .floating-shapes {
            position: absolute;
            inset: 0;
            overflow: hidden;
            pointer-events: none;
        }
        .floating-shapes .shape {
            position: absolute;
            background: linear-gradient(135deg, rgba(17,17,17,0.03) 0%, rgba(17,17,17,0.01) 100%);
            border-radius: 50%;
            animation: float 20s ease-in-out infinite;
        }
        @keyframes float {
            0%, 100% { transform: translate(0, 0) rotate(0deg); }
            25% { transform: translate(10px, -20px) rotate(5deg); }
            50% { transform: translate(-5px, 10px) rotate(-3deg); }
            75% { transform: translate(15px, 5px) rotate(3deg); }
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center font-sans text-obsidian relative overflow-hidden">
    <!-- Background -->
    <div class="fixed inset-0 technical-grid pointer-events-none"></div>
    <div class="floating-shapes">
        <div class="shape" style="width: 300px; height: 300px; top: 10%; left: 5%; animation-delay: 0s;"></div>
        <div class="shape" style="width: 200px; height: 200px; top: 60%; right: 10%; animation-delay: -5s;"></div>
        <div class="shape" style="width: 150px; height: 150px; bottom: 20%; left: 20%; animation-delay: -10s;"></div>
    </div>

    <!-- Toast Container -->
    <div id="toastContainer" class="fixed top-6 left-1/2 -translate-x-1/2 z-50 flex flex-col items-center gap-3"></div>

    <!-- Login Card -->
    <div class="relative z-10 w-full max-w-md px-6">
        <div class="login-card rounded-2xl p-10">
            <!-- Top Border Accent -->
            <div class="absolute top-0 left-0 right-0 h-1 bg-gradient-to-r from-obsidian via-obsidian/60 to-transparent rounded-t-2xl"></div>

            <!-- Header -->
            <div class="text-center mb-10">
                <div class="inline-flex items-center justify-center w-14 h-14 bg-obsidian rounded-xl mb-5 shadow-lg shadow-obsidian/20">
                    <i data-lucide="graduation-cap" class="w-7 h-7 text-white"></i>
                </div>
                <h1 class="text-2xl font-semibold tracking-tight text-obsidian mb-2">学生管理系统</h1>
                <p class="text-sm text-subtle">Student Management System</p>
            </div>

            <!-- Form -->
            <form id="loginForm" onsubmit="return handleLogin(event)">
                <div class="space-y-5">
                    <!-- Username -->
                    <div>
                        <label class="block text-xs font-medium text-charcoal mb-2 uppercase tracking-wider">用户名</label>
                        <div class="relative">
                            <div class="absolute left-4 top-1/2 -translate-y-1/2 text-subtle">
                                <i data-lucide="user" class="w-4 h-4"></i>
                            </div>
                            <input 
                                type="text" 
                                id="username" 
                                name="username"
                                class="input-field w-full pl-11 pr-4 py-3 bg-canvas border border-border rounded-lg text-sm text-obsidian placeholder:text-subtle/60 focus:outline-none"
                                placeholder="请输入用户名"
                                required
                                autocomplete="username"
                            >
                        </div>
                    </div>

                    <!-- Password -->
                    <div>
                        <label class="block text-xs font-medium text-charcoal mb-2 uppercase tracking-wider">密码</label>
                        <div class="relative">
                            <div class="absolute left-4 top-1/2 -translate-y-1/2 text-subtle">
                                <i data-lucide="lock" class="w-4 h-4"></i>
                            </div>
                            <input 
                                type="password" 
                                id="password" 
                                name="password"
                                class="input-field w-full pl-11 pr-4 py-3 bg-canvas border border-border rounded-lg text-sm text-obsidian placeholder:text-subtle/60 focus:outline-none"
                                placeholder="请输入密码"
                                required
                                autocomplete="current-password"
                            >
                        </div>
                    </div>

                    <!-- Submit Button -->
                    <button 
                        type="submit" 
                        id="loginBtn"
                        class="group relative w-full py-3.5 mt-2 btn-primary text-white text-sm font-semibold rounded-lg overflow-hidden flex items-center justify-center gap-2"
                    >
                        <div class="shimmer-layer absolute inset-0 bg-gradient-to-r from-transparent via-white/15 to-transparent"></div>
                        <span id="loginText" class="relative z-10">登 录</span>
                        <span id="loginSpinner" class="hidden relative z-10">
                            <span class="spinner w-4 h-4 inline-block text-white"></span>
                        </span>
                        <i data-lucide="arrow-right" class="w-4 h-4 relative z-10 transition-transform group-hover:translate-x-1" id="loginArrow"></i>
                    </button>
                </div>
            </form>

            <!-- Footer -->
            <div class="mt-8 pt-6 border-t border-border/60">
                <p class="text-center text-xs text-subtle">
                    <span class="inline-flex items-center gap-1.5">
                        <span class="w-1.5 h-1.5 rounded-full bg-emerald-500"></span>
                        系统运行正常
                    </span>
                </p>
            </div>
        </div>

        <!-- Version Info -->
        <p class="text-center text-[10px] text-subtle/60 mt-6 font-mono">v1.0.0 © 2026</p>
    </div>

    <script>
        lucide.createIcons();

        function showToast(message, type) {
            var container = document.getElementById('toastContainer');
            var toast = document.createElement('div');
            var isSuccess = type === 'success';
            
            toast.className = 'toast-enter flex items-center gap-3 px-5 py-3.5 rounded-xl shadow-xl ' +
                (isSuccess 
                    ? 'bg-obsidian text-white' 
                    : 'bg-white border border-red-200 text-red-700');
            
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

        function handleLogin(e) {
            e.preventDefault();
            
            var username = document.getElementById('username').value.trim();
            var password = document.getElementById('password').value;
            var loginBtn = document.getElementById('loginBtn');
            var loginText = document.getElementById('loginText');
            var loginSpinner = document.getElementById('loginSpinner');
            var loginArrow = document.getElementById('loginArrow');

            if (!username || !password) {
                showToast('请输入用户名和密码', 'error');
                return false;
            }

            loginBtn.disabled = true;
            loginText.textContent = '登录中';
            loginSpinner.classList.remove('hidden');
            loginArrow.classList.add('hidden');

            var xhr = new XMLHttpRequest();
            xhr.open('POST', '${pageContext.request.contextPath}/doLogin', true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');

            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4) {
                    loginBtn.disabled = false;
                    loginText.textContent = '登 录';
                    loginSpinner.classList.add('hidden');
                    loginArrow.classList.remove('hidden');

                    if (xhr.status === 200) {
                        try {
                            var result = JSON.parse(xhr.responseText);
                            if (result.code === 200) {
                                showToast('登录成功', 'success');
                                setTimeout(function() {
                                    window.location.href = '${pageContext.request.contextPath}/index';
                                }, 600);
                            } else {
                                showToast(result.message || '登录失败', 'error');
                            }
                        } catch (e) {
                            showToast('响应解析错误', 'error');
                        }
                    } else {
                        showToast('网络错误，请稍后重试', 'error');
                    }
                }
            };

            xhr.send('username=' + encodeURIComponent(username) + '&password=' + encodeURIComponent(password));
            return false;
        }
    </script>
</body>
</html>
