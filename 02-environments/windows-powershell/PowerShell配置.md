# Windows PowerShell 配置指南

> 配置和优化 Windows 11 自带的 PowerShell 环境，为 Shell 学习做好准备。

## 什么是 PowerShell？

PowerShell 是微软开发的命令行 shell 和脚本语言，基于 .NET 框架。与传统的 cmd 相比，PowerShell 具有：

- **面向对象**：处理的是对象，而不仅仅是文本
- **强大的管道**：可以传递复杂对象
- **丰富的 cmdlet**：超过 200 个内置命令
- **跨平台**：PowerShell 7+ 支持 Windows、macOS、Linux

## 检查 PowerShell 版本

```powershell
# 查看 PowerShell 版本
$PSVersionTable.PSVersion

# 查看详细信息
Get-Host | Select-Object Version
```

**推荐版本**：

- PowerShell 5.1（Windows 11 自带）
- PowerShell 7+（跨平台版本，推荐安装）

## 基本配置

### 1. 设置执行策略

Windows 默认禁止运行脚本，需要修改执行策略：

```powershell
# 以管理员身份运行 PowerShell

# 查看当前策略
Get-ExecutionPolicy

# 设置当前用户的执行策略（推荐）
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# 或者设置为允许所有脚本（不推荐用于生产环境）
Set-ExecutionPolicy -ExecutionPolicy Unrestricted -Scope CurrentUser
```

**执行策略说明**：

- `Restricted`：禁止所有脚本（默认值）
- `RemoteSigned`：本地脚本可运行，远程脚本需要签名
- `Unrestricted`：允许所有脚本，运行前提示
- `Bypass`：允许所有脚本，不提示

### 2. 配置 PowerShell Profile

PowerShell Profile 是启动时自动运行的脚本，可以自定义你的环境。

```powershell
# 创建或编辑 Profile 文件
if (!(Test-Path -Path $PROFILE)) {
    New-Item -ItemType File -Path $PROFILE -Force
}

# 打开 Profile 文件进行编辑
notepad $PROFILE
```

**推荐的 Profile 配置**：

```powershell
# ============================================
# PowerShell Profile
# ============================================

# 设置控制台编码为 UTF-8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

# 设置默认位置
Set-Location ~

# 定义常用别名
Set-Alias -Name ll -Value Get-ChildItem
Set-Alias -Name grep -Value Select-String
Set-Alias -Name touch -Value New-Item

# 定义常用函数
function Get-History-All {
    Get-Content (Get-PSReadLineOption).HistorySavePath
}

function Find-File($name) {
    Get-ChildItem -Path . -Recurse -Filter $name -ErrorAction SilentlyContinue
}

function Get-Path {
    $env:PATH -split ";"
}

# 显示友好的欢迎信息
Write-Host ""
Write-Host "Welcome to PowerShell!" -ForegroundColor Green
Write-Host "Type 'Get-Help' for help, 'Get-Command' for available commands."
Write-Host ""
```

### 3. 安装 PSReadLine（命令行增强）

PSReadLine 提供命令行编辑增强功能，如历史记录搜索、语法高亮等。

```powershell
# 检查是否已安装
Get-Module -ListAvailable -Name PSReadLine

# 安装或更新
Install-Module -Name PSReadLine -Force -SkipPublisherCheck

# 配置 PSReadLine
Set-PSReadLineOption -EditMode Windows
Set-PSReadLineOption -HistorySearchCursorMovesToEnd
Set-PSReadLineOption -BellStyle None
```

### 4. 配置命令行提示符

可以使用 `Oh My Posh` 来美化命令行提示符：

```powershell
# 安装 Oh My Posh
winget install JanDeDobbeleer.OhMyPosh

# 或者使用 scoop
scoop install oh-my-posh

# 初始化 Oh My Posh（添加到 Profile）
oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\powerline.omp.json" | Invoke-Expression
```

## 常用 PowerShell 命令

### 文件和目录操作

```powershell
# 列出文件和目录
Get-ChildItem              # 等同于 ls
Get-ChildItem -Force       # 显示隐藏文件
Get-ChildItem -Recurse     # 递归显示

# 切换目录
Set-Location C:\           # 等同于 cd
Set-Location ~             # 回到主目录

# 创建目录
New-Item -ItemType Directory -Path "new-folder"

# 复制文件
Copy-Item -Path "source.txt" -Destination "dest.txt"

# 移动/重命名文件
Move-Item -Path "old.txt" -Destination "new.txt"

# 删除文件
Remove-Item -Path "file.txt"
Remove-Item -Path "folder" -Recurse  # 删除目录
```

### 文本处理

```powershell
# 读取文件内容
Get-Content "file.txt"

# 写入文件
Set-Content -Path "file.txt" -Value "Hello World"
Add-Content -Path "file.txt" -Value "New line"

# 搜索文本
Select-String -Path "file.txt" -Pattern "search"

# 替换文本
(Get-Content "file.txt") -replace "old", "new" | Set-Content "file.txt"
```

### 进程管理

```powershell
# 查看进程
Get-Process

# 查看特定进程
Get-Process -Name "chrome"

# 停止进程
Stop-Process -Name "notepad" -Force
```

### 网络操作

```powershell
# 测试网络连接
Test-Connection -ComputerName google.com

# 下载文件
Invoke-WebRequest -Uri "https://example.com/file.txt" -OutFile "file.txt"

# 或者使用别名
curl -o file.txt https://example.com/file.txt
```

## 安装 PowerShell 7（推荐）

PowerShell 7 是跨平台版本，性能更好，功能更强大。

### 安装方法

```powershell
# 方法 1：使用 winget（推荐）
winget install Microsoft.PowerShell

# 方法 2：使用 MSI 安装程序
# 下载地址：https://github.com/PowerShell/PowerShell/releases

# 方法 3：使用 scoop
scoop install pwsh
```

### PowerShell 7 与 Windows PowerShell 的区别

| 特性 | Windows PowerShell 5.1 | PowerShell 7+ |
| ------ | ------------------------ | --------------- |
| 平台 | Windows Only | Windows、macOS、Linux |
| .NET 版本 | .NET Framework 4.x | .NET 6+ |
| 性能 | 一般 | 更好 |
| 新功能 | 维护模式 | 持续更新 |
| 并行处理 | 有限 | 大幅增强 |

### 迁移 Profile

```powershell
# 复制旧 Profile 到 PowerShell 7
Copy-Item -Path $PROFILE -Destination "$env:USERPROFILE\Documents\PowerShell\Microsoft.PowerShell_profile.ps1"
```

## 与 WSL2 集成

### 在 PowerShell 中启动 WSL

```powershell
# 启动默认 WSL 发行版
wsl

# 启动指定发行版
wsl -d Ubuntu-22.04

# 在 WSL 中执行命令
wsl ls -la /home
```

### 在 WSL 中调用 PowerShell

```bash
# 在 WSL 中运行 PowerShell 命令
powershell.exe -Command "Get-Process"

# 打开 PowerShell 窗口
powershell.exe
```

## 常见问题

### 问题 1：脚本无法运行

**错误**：`无法加载文件，因为在此系统上禁止运行脚本`

**解决**：

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### 问题 2：中文乱码

**解决**：在 Profile 中添加：

```powershell
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8
chcp 65001
```

### 问题 3：命令找不到

**解决**：检查 PATH 环境变量：

```powershell
$env:PATH -split ";"

# 添加路径到 PATH
$env:PATH += ";C:\new\path"
```

## 学习路径建议

完成 PowerShell 配置后，建议的学习路径：

1. **04-powershell/basics** - 学习 PowerShell 基础
2. **04-powershell/cmdlets** - 掌握常用 Cmdlet
3. **04-powershell/scripting** - 学习脚本编写
4. **03-core-syntax** - 学习通用 Shell 语法（Bash/Zsh）

## 下一步

配置完成后，进入 [PowerShell基础](../../04-powershell/basics/PowerShell基础.md) 开始学习 PowerShell 核心概念。

---

*最后更新：2026年7月23日*
