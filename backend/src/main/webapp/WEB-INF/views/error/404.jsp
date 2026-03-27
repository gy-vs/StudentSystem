<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 | 页面不存在</title>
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
        }
        .technical-grid {
            background-size: 40px 40px;
            background-image:
                linear-gradient(to right, rgba(0, 0, 0, 0.03) 1px, transparent 1px),
                linear-gradient(to bottom, rgba(0, 0, 0, 0.03) 1px, transparent 1px);
        }
        .glitch-effect {
            animation: glitch 2s ease-in-out infinite;
        }
        @keyframes glitch {
            0%, 100% { transform: translate(0); }
            20% { transform: translate(-2px, 2px); }
            40% { transform: translate(2px, -2px); }
            60% { transform: translate(-1px, -1px); }
            80% { transform: translate(1px, 1px); }
        }
        .float-animation {
            animation: float 6s ease-in-out infinite;
        }
        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }
        .btn-primary {
            transition: all 0.3s cubic-bezier(0.2, 0.8, 0.2, 1);
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px -5px rgba(17, 17, 17, 0.3);
        }
        .path-line {
            stroke-dasharray: 1000;
            stroke-dashoffset: 1000;
            animation: drawLine 3s ease forwards;
        }
        @keyframes drawLine {
            to { stroke-dashoffset: 0; }
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center font-sans text-obsidian relative overflow-hidden">
    <!-- Background Grid -->
    <div class="fixed inset-0 technical-grid pointer-events-none"></div>
    
    <!-- Decorative Elements -->
    <div class="fixed inset-0 pointer-events-none overflow-hidden">
        <div class="absolute top-1/4 left-1/4 w-64 h-64 bg-obsidian/5 rounded-full blur-3xl"></div>
        <div class="absolute bottom-1/4 right-1/4 w-96 h-96 bg-obsidian/3 rounded-full blur-3xl"></div>
    </div>
    
    <!-- Content -->
    <div class="relative z-10 text-center px-6 max-w-lg">
        <!-- SVG Illustration -->
        <div class="mb-8 float-animation">
            <svg width="200" height="160" viewBox="0 0 200 160" fill="none" class="mx-auto" xmlns="http://www.w3.org/2000/svg">
                <!-- Path -->
                <path class="path-line" d="M20 140 Q50 100 80 120 T140 80 T180 100" stroke="#E5E5E5" stroke-width="2" fill="none"/>
                <!-- Broken Link Icon -->
                <g class="glitch-effect">
                    <rect x="60" y="40" width="80" height="80" rx="12" fill="white" stroke="#E5E5E5" stroke-width="2"/>
                    <circle cx="85" cy="75" r="12" stroke="#111111" stroke-width="2" fill="none"/>
                    <circle cx="115" cy="85" r="12" stroke="#111111" stroke-width="2" fill="none"/>
                    <path d="M92 68 L108 92" stroke="#111111" stroke-width="2" stroke-linecap="round"/>
                    <path d="M75 60 L65 50" stroke="#E5E5E5" stroke-width="2" stroke-linecap="round"/>
                    <path d="M125 100 L135 110" stroke="#E5E5E5" stroke-width="2" stroke-linecap="round"/>
                </g>
                <!-- Dots -->
                <circle cx="30" cy="60" r="3" fill="#E5E5E5"/>
                <circle cx="170" cy="50" r="4" fill="#E5E5E5"/>
                <circle cx="150" cy="130" r="3" fill="#E5E5E5"/>
            </svg>
        </div>
        
        <!-- Error Code -->
        <div class="mb-4">
            <span class="inline-block px-4 py-1.5 bg-white border border-border rounded-full text-xs font-mono text-subtle">
                ERROR CODE
            </span>
        </div>
        
        <h1 class="text-8xl md:text-9xl font-bold text-obsidian tracking-tighter mb-4 leading-none">
            404
        </h1>
        
        <h2 class="text-xl md:text-2xl font-semibold text-obsidian mb-3">
            页面不存在
        </h2>
        
        <p class="text-subtle text-sm mb-8 max-w-sm mx-auto leading-relaxed">
            您访问的页面可能已被删除、移动或从未存在过。请检查URL是否正确。
        </p>
        
        <!-- Actions -->
        <div class="flex items-center justify-center gap-4">
            <a href="${pageContext.request.contextPath}/" 
               class="btn-primary inline-flex items-center gap-2 px-6 py-3 bg-obsidian text-white text-sm font-semibold rounded-lg">
                <i data-lucide="home" class="w-4 h-4"></i>
                返回首页
            </a>
            <button onclick="history.back()" 
                    class="inline-flex items-center gap-2 px-6 py-3 bg-white border border-border text-obsidian text-sm font-medium rounded-lg hover:border-obsidian/40 transition-colors">
                <i data-lucide="arrow-left" class="w-4 h-4"></i>
                返回上页
            </button>
        </div>
        
        <!-- Help Link -->
        <div class="mt-12 pt-8 border-t border-border/60">
            <p class="text-xs text-subtle">
                如果问题持续存在，请
                <a href="#" class="text-obsidian underline underline-offset-2 hover:no-underline">联系管理员</a>
            </p>
        </div>
    </div>
    
    <!-- Version -->
    <div class="fixed bottom-6 left-1/2 -translate-x-1/2">
        <span class="text-[10px] font-mono text-subtle/50">学生管理系统 v1.0.0</span>
    </div>
    
    <script>
        lucide.createIcons();
    </script>
</body>
</html>
