# Windows 开发环境一键安装

换新电脑、重装系统后，一条命令配好全部开发环境。

## 安装了什么

### 语言类
| 工具 | 说明 |
|---|---|
| Node.js (LTS) | JavaScript 运行时，自带 npm |
| Python 3.13 | 自带 pip |
| Java 21 (JDK) | 企业级开发 |
| Go | 云原生/后端/CLI |
| MinGW-w64 | C/C++ 编译器 (GCC + G++) |
| Rust | 系统编程 |

### 工具类
| 工具 | 说明 |
|---|---|
| Git | 版本控制 + Unix 命令 (cat/grep/ls/tar/ssh...) |
| pnpm | 比 npm 快 3 倍的包管理器 |
| nvm-windows | Node 版本切换 |
| aria2 | 多线程下载 (类似 IDM) |
| ffmpeg | 音视频处理 |
| GitHub CLI (gh) | 终端管理 GitHub |

### Python 库
numpy, pandas, matplotlib, rich, black, mypy, fastapi, uvicorn, pyinstaller, requests, flask, pytest, pillow

### 可选
VSCode, IntelliJ IDEA (Community), Windows Terminal

---

## 使用方法

### 第 1 步：打开 PowerShell（管理员）

按 `Win + X`，选择「终端 (管理员)」或「PowerShell (管理员)」

### 第 2 步：允许脚本运行

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

### 第 3 步：运行安装

**全部安装：**

```powershell
.\setup.ps1
```

**按类别安装：**

```powershell
.\setup.ps1 -Category "语言类"    # 只装编程语言
.\setup.ps1 -Category "工具类"    # 只装命令行工具
.\setup.ps1 -Category "Python类"  # 只装 Python 库
.\setup.ps1 -Category "可选类"    # 只装 IDE
```

### 第 4 步：重启终端

关掉当前 PowerShell，新开一个窗口，所有命令即可使用。

---

## 验证安装

```powershell
node --version     # Node.js
python --version   # Python
java --version     # Java
go version         # Go
gcc --version      # C 编译器
rustc --version    # Rust
git --version      # Git
pnpm --version     # pnpm
ffmpeg -version    # ffmpeg
aria2c --version   # aria2
```

---

## 常见问题

**Q: 提示「无法加载文件 setup.ps1」？**
A: 没执行第 2 步的 `Set-ExecutionPolicy`，先跑那条命令。

**Q: winget 命令找不到？**
A: 你的 Windows 版本太旧。Windows 10 1809+ 或 Windows 11 自带 winget。如果确实没有，去 Microsoft Store 搜「应用安装程序」安装。

**Q: 某个工具安装失败？**
A: 网络问题，重跑一次脚本。装过的会自动跳过，不会重复安装。

**Q: 能不能卸载？**
A: `winget list` 查看已安装，`winget uninstall --id <包ID>` 卸载。

**Q: Rust 装到一半卡住了？**
A: Rust 安装器是 GUI 的，桌面会弹出窗口，一路点「下一步」就行。如果没看到窗口，看看任务栏。

---

## 自定义

脚本里的包 ID 是标准 winget 名称。想加减工具，编辑 `setup.ps1`，增删 `Install-App` 行即可。

搜索可用包：

```powershell
winget search 关键词
```

---

## 系统备份与还原

装完开发环境别急着用，先给整块盘做一个镜像。重装一次环境的成本远高于备份一次。

- 工具：TeraByte Image for Windows —— 在线热备份（VSS 快照，不用进 PE）、写完回读校验、PE 里便携版直接恢复
- 镜像只存已用数据并压缩，465GB 的盘实际约 27GB
- 完整命令、校验判据、恢复步骤、实测数据：[docs/系统备份与还原.md](docs/系统备份与还原.md)

---
## 相关项目

- [Claude Code + DeepSeek 代理修复](https://github.com/foweh/claude-deepseek-fix)
- [Claude Code 自动跳过确认](https://github.com/foweh/claude-code-auto-yes)
