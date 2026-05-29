# Windows 开发环境一键安装脚本
# 使用 winget 包管理器，支持断点续装，装过的自动跳过
# 
# 使用方法：
#   1. 右键以管理员身份运行 PowerShell
#   2. 输入: Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
#   3. 输入: .\setup.ps1
#   4. 或者安装特定类别: .\setup.ps1 -Category "语言类"

param(
    [string]$Category = "all"  # all / 语言类 / 工具类 / Python类 / 可选类
)

$ErrorActionPreference = "Continue"
$total = 0
$done = 0

function Write-Step {
    param([string]$Text, [string]$Color = "Cyan")
    Write-Host "`n=== $Text ===" -ForegroundColor $Color
}

function Install-App {
    param([string]$Id, [string]$Name)
    $total++
    Write-Host "[$total] Installing $Name ($Id)..." -ForegroundColor Yellow
    winget install --id $Id --accept-source-agreements --accept-package-agreements --silent 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "    Done: $Name" -ForegroundColor Green
        $done++
    } elseif ($LASTEXITCODE -eq -1978335189) {
        Write-Host "    Skipped (already installed): $Name" -ForegroundColor Gray
        $done++
    } else {
        Write-Host "    Failed: $Name (code $LASTEXITCODE)" -ForegroundColor Red
    }
}

# ============================================
# 语言类：编程语言运行时和编译器
# ============================================
if ($Category -in @("all", "语言类")) {
    Write-Step "语言类" "Cyan"

    # Node.js (自带 npm)
    Install-App -Id "OpenJS.NodeJS.LTS" -Name "Node.js (LTS)"

    # Python 3.13
    Install-App -Id "Python.Python.3.13" -Name "Python 3.13"

    # Java 21 (OpenJDK)
    Install-App -Id "Oracle.JDK.21" -Name "Java 21 (JDK)"

    # Go
    Install-App -Id "GoLang.Go" -Name "Go"

    # MinGW-w64 (C/C++ 编译器: GCC + G++)
    Install-App -Id "BrechtSanders.WinLibs.POSIX.UCRT" -Name "MinGW-w64 (GCC/G++)"

    # Rust
    Install-App -Id "Rustlang.Rustup" -Name "Rust"
}

# ============================================
# 工具类：日常开发必备命令行工具
# ============================================
if ($Category -in @("all", "工具类")) {
    Write-Step "工具类" "Cyan"

    # Git
    Install-App -Id "Git.Git" -Name "Git"

    # pnpm (快速 Node 包管理)
    Install-App -Id "pnpm.pnpm" -Name "pnpm"

    # nvm-windows (Node 版本管理)
    Install-App -Id "CoreyButler.NVMforWindows" -Name "nvm-windows"

    # aria2 (多线程下载)
    Install-App -Id "aria2.aria2" -Name "aria2"

    # ffmpeg (音视频处理)
    Install-App -Id "Gyan.FFmpeg" -Name "ffmpeg"

    # curl (已内置，确保最新)
    # Install-App -Id "cURL.cURL" -Name "curl"

    # GitHub CLI
    Install-App -Id "GitHub.cli" -Name "GitHub CLI (gh)"
}

# ============================================
# Python 类：Python 常用库
# ============================================
if ($Category -in @("all", "Python类")) {
    Write-Step "Python 类 (pip 安装)" "Cyan"

    # 配置清华镜像加速
    $total++
    Write-Host "[$total] Configuring pip mirror (Tsinghua)..." -ForegroundColor Yellow
    pip config set global.index-url https://pypi.tuna.tsinghua.edu.cn/simple 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "    Done: pip mirror" -ForegroundColor Green
        $done++
    }

    # 常用库
    $pkgs = @(
        "numpy",           # 数值计算
        "pandas",          # 数据处理
        "matplotlib",      # 数据可视化
        "rich",            # 终端美化输出
        "black",           # 代码格式化
        "mypy",            # 类型检查
        "fastapi",         # Web API 框架
        "uvicorn",         # ASGI 服务器
        "pyinstaller",     # 打包 .exe
        "requests",        # HTTP 请求
        "flask",           # Web 微框架
        "pytest",          # 测试框架
        "pillow"           # 图像处理
    )
    foreach ($pkg in $pkgs) {
        $total++
        Write-Host "[$total] Installing pip: $pkg..." -ForegroundColor Yellow
        pip install $pkg -q 2>&1 | Out-Null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "    Done: $pkg" -ForegroundColor Green
            $done++
        } else {
            Write-Host "    Failed: $pkg" -ForegroundColor Red
        }
    }
}

# ============================================
# 可选类：IDE 和编辑器
# ============================================
if ($Category -in @("all", "可选类")) {
    Write-Step "可选类 (IDE/编辑器)" "Cyan"

    # VSCode
    Install-App -Id "Microsoft.VisualStudioCode" -Name "Visual Studio Code"

    # IntelliJ IDEA Community
    Install-App -Id "JetBrains.IntelliJIDEA.Community" -Name "IntelliJ IDEA (Community)"

    # Windows Terminal
    Install-App -Id "Microsoft.WindowsTerminal" -Name "Windows Terminal"
}

# ============================================
# 收尾
# ============================================
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  安装完成: $done / $total" -ForegroundColor $(if ($done -eq $total) { "Green" } else { "Yellow" })
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "下一步:" -ForegroundColor White
Write-Host "  1. 重启终端（新开一个 CMD/PowerShell 窗口）" -ForegroundColor Gray
Write-Host "  2. 验证: gcc --version  /  go version  /  python --version" -ForegroundColor Gray
Write-Host "  3. Rust 需额外确认: 桌面会有弹窗，一路回车即可" -ForegroundColor Gray
Write-Host ""
