<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>500 | 服务器错误</title>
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
        .pulse-ring {
            animation: pulseRing 2s ease-out infinite;
        }
        @keyframes pulseRing {
            0% { transform: scale(0.9); opacity: 1; }
            100% { transform: scale(1.3); opacity: 0; }
        }
        .gear-rotate {
            animation: gearSpin 4s linear infinite;
            transform-origin: center;
        }
        .gear-rotate-reverse {
            animation: gearSpinReverse 3s linear infinite;
            transform-origin: center;
        }
        @keyframes gearSpin {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
        @keyframes gearSpinReverse {
            from { transform: rotate(360deg); }
            to { transform: rotate(0deg); }
        }
        .shake-animation {
            animation: shake 0.5s ease-in-out infinite;
        }
        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-2px); }
            75% { transform: translateX(2px); }
        }
        .btn-primary {
            transition: all 0.3s cubic-bezier(0.2, 0.8, 0.2, 1);
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px -5px rgba(239, 68, 68, 0.3);
        }
        .status-dot {
            animation: blink 1.5s ease-in-out infinite;
        }
        @keyframes blink {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.3; }
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center font-sans text-obsidian relative overflow-hidden">
    <!-- Background Grid -->
    <div class="fixed inset-0 technical-grid pointer-events-none"></div>
    
    <!-- Decorative Elements -->
    <div class="fixed inset-0 pointer-events-none overflow-hidden">
        <div class="absolute top-1/3 left-1/3 w-72 h-72 bg-red-500/5 rounded-full blur-3xl"></div>
        <div class="absolute bottom-1/3 right-1/3 w-80 h-80 bg-red-500/3 rounded-full blur-3xl"></div>
    </div>
    
    <!-- Content -->
    <div class="relative z-10 text-center px-6 max-w-lg">
        <!-- SVG Illustration -->
        <div class="mb-8 relative">
            <svg width="200" height="160" viewBox="0 0 200 160" fill="none" class="mx-auto" xmlns="http://www.w3.org/2000/svg">
                <!-- Pulse Rings -->
                <circle class="pulse-ring" cx="100" cy="80" r="50" stroke="#FEE2E2" stroke-width="1" fill="none"/>
                <circle class="pulse-ring" style="animation-delay: 0.5s" cx="100" cy="80" r="50" stroke="#FEE2E2" stroke-width="1" fill="none"/>
                
                <!-- Main Circle -->
                <circle cx="100" cy="80" r="45" fill="white" stroke="#E5E5E5" stroke-width="2"/>
                
                <!-- Gears -->
                <g class="gear-rotate" style="transform-origin: 85px 70px">
                    <circle cx="85" cy="70" r="12" fill="none" stroke="#111111" stroke-width="2"/>
                    <circle cx="85" cy="70" r="4" fill="#111111"/>
                    <line x1="85" y1="58" x2="85" y2="55" stroke="#111111" stroke-width="2" stroke-linecap="round"/>
                    <line x1="85" y1="82" x2="85" y2="85" stroke="#111111" stroke-width="2" stroke-linecap="round"/>
                    <line x1="73" y1="70" x2="70" y2="70" stroke="#111111" stroke-width="2" stroke-linecap="round"/>
                    <line x1="97" y1="70" x2="100" y2="70" stroke="#111111" stroke-width="2" stroke-linecap="round"/>
                </g>
                
                <g class="gear-rotate-reverse" style="transform-origin: 115px 90px">
                    <circle cx="115" cy="90" r="10" fill="none" stroke="#EF4444" stroke-width="2"/>
                    <circle cx="115" cy="90" r="3" fill="#EF4444"/>
                    <line x1="115" y1="80" x2="115" y2="77" stroke="#EF4444" stroke-width="2" stroke-linecap="round"/>
                    <line x1="115" y1="100" x2="115" y2="103" stroke="#EF4444" stroke-width="2" stroke-linecap="round"/>
                </g>
                
                <!-- Warning Sign -->
                <g class="shake-animation">
                    <path d="M100 50 L108 65 L92 65 Z" fill="#EF4444"/>
                    <line x1="100" y1="55" x2="100" y2="60" stroke="white" stroke-width="2" stroke-linecap="round"/>
                    <circle cx="100" cy="62" r="1" fill="white"/>
                </g>
                
                <!-- Decorative Dots -->
                <circle cx="40" cy="50" r="3" fill="#FEE2E2"/>
                <circle cx="160" cy="60" r="4" fill="#FEE2E2"/>
                <circle cx="50" cy="120" r="3" fill="#FEE2E2"/>
                <circle cx="150" cy="130" r="3" fill="#FEE2E2"/>
            </svg>
        </div>
        
        <!-- Status Badge -->
        <div class="mb-4">
            <span class="inline-flex items-center gap-2 px-4 py-1.5 bg-red-50 border border-red-200 rounded-full text-xs font-mono text-red-600">
                <span class="status-dot w-1.5 h-1.5 rounded-full bg-red-500"></span>
                SERVER ERROR
            </span>
        </div>
        
        <h1 class="text-8xl md:text-9xl font-bold text-red-500 tracking-tighter mb-4 leading-none">
            500
        </h1>
        
        <h2 class="text-xl md:text-2xl font-semibold text-obsidian mb-3">
            服务器错误
        </h2>
        
        <p class="text-subtle text-sm mb-8 max-w-sm mx-auto leading-relaxed">
            服务器遇到了一些问题，正在尝试修复中。请稍后再试，或联系技术支持。
        </p>
        
        <!-- Actions -->
        <div class="flex items-center justify-center gap-4">
            <button onclick="location.reload()" 
                    class="btn-primary inline-flex items-center gap-2 px-6 py-3 bg-red-500 text-white text-sm font-semibold rounded-lg hover:bg-red-600">
                <i data-lucide="refresh-cw" class="w-4 h-4"></i>
                重新加载
            </button>
            <a href="${pageContext.request.contextPath}/" 
               class="inline-flex items-center gap-2 px-6 py-3 bg-white border border-border text-obsidian text-sm font-medium rounded-lg hover:border-obsidian/40 transition-colors">
                <i data-lucide="home" class="w-4 h-4"></i>
                返回首页
            </a>
        </div>
        
        <!-- Technical Info -->
        <div class="mt-12 pt-8 border-t border-border/60">
            <div class="inline-flex items-center gap-3 px-4 py-2 bg-canvas rounded-lg border border-border/60">
                <i data-lucide="info" class="w-4 h-4 text-subtle"></i>
                <span class="text-xs text-subtle">
                    错误ID: <span class="font-mono text-obsidian">${System.currentTimeMillis()}</span>
                </span>
            </div>
            <p class="text-xs text-subtle mt-4">
                如需帮助，请将错误ID提供给
                <a href="#" class="text-obsidian underline underline-offset-2 hover:no-underline">技术支持</a>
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
