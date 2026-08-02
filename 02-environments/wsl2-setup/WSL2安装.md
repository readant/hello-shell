# WSL2 安装与配置指南

> 从零开始在 Windows 11 上安装和配置 WSL2 (Windows Subsystem for Linux 2)，让你在 Windows 上体验完整的 Linux 环境。

## 什么是 WSL2？

WSL2（Windows Subsystem for Linux 2）是微软开发的兼容层，允许你在 Windows 上运行真正的 Linux 内核。与 WSL1 相比，WSL2 提供了：

- **完整的 Linux 内核**：更好的兼容性
- **更高的性能**：文件系统性能提升 3-5 倍
- **完整的系统调用兼容性**：支持 Docker、Node.js 等工具
- **更好的 Linux 发行版支持**：可以运行 Ubuntu、Debian、Kali Linux 等

## 前置条件

- Windows 10 版本 1903 或更高版本（推荐 Windows 11）
- 64 位处理器
- 在 BIOS 中启用虚拟化（Intel VT-x 或 AMD-V）
- 至少 4GB RAM（推荐 8GB）

## 安装步骤

### 方法一：一键安装（推荐）

在 **管理员权限的 PowerShell** 中运行：

```powershell
# 1. 启用 WSL 功能
dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart

# 2. 启用虚拟机平台
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart

# 3. 重启电脑
Restart-Computer

# 4. 重启后，设置 WSL2 为默认版本
wsl --set-default-version 2

# 5. 安装 Ubuntu（默认发行版）
wsl --install
```

### 方法二：手动安装

如果一键安装失败，可以尝试手动安装：

#### 步骤 1：启用 WSL 功能

```powershell
# 以管理员身份运行 PowerShell
dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart
```

#### 步骤 2：启用虚拟机平台

```powershell
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart
```

#### 步骤 3：重启电脑

```powershell
Restart-Computer
```

#### 步骤 4：下载并安装 WSL2 Linux 内核更新包

1. 访问微软官方下载页面：<https://aka.ms/wsl2kernel>
2. 下载 `wsl_update_x64.msi`
3. 运行安装程序

#### 步骤 5：设置 WSL2 为默认版本

```powershell
wsl --set-default-version 2
```

#### 步骤 6：安装 Linux 发行版

从 Microsoft Store 安装 Ubuntu，或者使用命令：

```powershell
# 安装 Ubuntu 22.04
wsl --install -d Ubuntu-22.04

# 或者安装 Ubuntu 20.04
wsl --install -d Ubuntu-20.04
```

## 常见安装问题及解决方案

### 问题 1：找不到安装包 `wsl.2.6.3.0.x64.msi`

**错误信息**：

```
The feature you are trying to use is on a network resource that is unavailable.
```

**解决方案**：

#### 方案 A：指定本地缓存路径

1. 在错误对话框的 "Use source" 框中输入：

   ```
   C:\Users\你的用户名\AppData\Local\Temp\
   ```

2. 点击 "Browse" 手动查找安装包
3. 如果找不到，尝试方案 B

#### 方案 B：重新下载安装包

1. 访问微软官方下载页面：<https://aka.ms/wsl2kernel>
2. 下载 `wsl_update_x64.msi`
3. 在错误对话框中指定下载路径

#### 方案 C：使用 DISM 命令安装

```powershell
# 以管理员身份运行
dism /online /add-package /packagepath:"C:\path\to\wsl_update_x64.msi"
```

#### 方案 D：重置 WSL 组件

```powershell
# 以管理员身份运行
wsl --shutdown
wsl --unregister Ubuntu
wsl --install -d Ubuntu
```

### 问题 2：虚拟化未启用

**错误信息**：

```
WslRegisterDistribution failed with error: 0x80370102
```

**解决方案**：

1. **检查虚拟化是否启用**：

   ```powershell
   # 打开任务管理器 → 性能 → CPU
   # 查看"虚拟化"是否显示"已启用"
   ```

2. **在 BIOS 中启用虚拟化**：
   - 重启电脑，进入 BIOS（通常是 F2、F10、Del 键）
   - 找到虚拟化选项（Intel VT-x 或 AMD-V）
   - 启用它
   - 保存并退出

3. **启用 Hyper-V（如果需要）**：

   ```powershell
   dism.exe /online /enable-feature /featurename:Hyper-V-All /all /norestart
   ```

### 问题 3：安装后无法启动 Ubuntu

**错误信息**：

```
WslRegisterDistribution failed with error: 0x800701bc
```

**解决方案**：

1. **确保 WSL2 内核已安装**：

   ```powershell
   wsl --update
   ```

2. **设置 WSL2 为默认版本**：

   ```powershell
   wsl --set-default-version 2
   ```

3. **重新安装 Ubuntu**：

   ```powershell
   wsl --unregister Ubuntu
   wsl --install -d Ubuntu
   ```

### 问题 4：网络连接问题

**症状**：WSL 内无法访问外网

**解决方案**：

1. **检查 DNS 配置**：

   ```bash
   # 在 WSL 中运行
   cat /etc/resolv.conf
   ```

2. **手动设置 DNS**：

   ```bash
   # 在 WSL 中运行
   sudo rm /etc/resolv.conf
   echo "nameserver 8.8.8.8" | sudo tee /etc/resolv.conf
   echo "nameserver 8.8.4.4" | sudo tee -a /etc/resolv.conf
   ```

3. **防止 DNS 被覆盖**：

   ```bash
   # 创建 /etc/wsl.conf
   sudo tee /etc/wsl.conf << EOF
   [network]
   generateResolvConf = false
   EOF
   ```

### 问题 5：文件权限问题

**症状**：在 WSL 和 Windows 之间复制文件时出现权限问题

**解决方案**：

1. **设置默认权限**：

   ```bash
   # 在 WSL 中运行
   sudo umask 022
   ```

2. **挂载 Windows 盘符时指定权限**：

   ```bash
   # 在 /etc/wsl.conf 中添加
   [automount]
   options = "metadata,umask=22,fmask=11"
   ```

## 安装后的基本配置

### 1. 更新系统

```bash
# 在 Ubuntu 终端中运行
sudo apt update && sudo apt upgrade -y
```

### 2. 安装常用工具

```bash
# 基础工具
sudo apt install -y curl wget git vim nano

# 开发工具
sudo apt install -y build-essential python3 python3-pip nodejs npm

# 网络工具
sudo apt install -y net-tools iputils-ping
```

### 3. 配置 Git

```bash
# 设置用户名和邮箱
git config --global user.name "你的名字"
git config --global user.email "你的邮箱"

# 生成 SSH 密钥
ssh-keygen -t ed25519 -C "你的邮箱"
```

### 4. 配置 Shell

```bash
# 安装 Oh My Zsh（可选）
sudo apt install -y zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# 设置默认 Shell
chsh -s $(which zsh)
```

## WSL2 常用命令

```powershell
# 查看已安装的发行版
wsl --list --verbose

# 启动默认发行版
wsl

# 启动指定发行版
wsl -d Ubuntu-22.04

# 关闭所有 WSL 实例
wsl --shutdown

# 更新 WSL
wsl --update

# 查看 WSL 版本
wsl --version

# 卸载发行版
wsl --unregister Ubuntu

# 导出发行版
wsl --export Ubuntu ubuntu-backup.tar

# 导入发行版
wsl --import Ubuntu-Backup C:\WSL\Ubuntu-Backup .\ubuntu-backup.tar
```

## WSL2 与 Windows 集成

### 在 Windows 资源管理器中访问 WSL

1. 在文件资源管理器地址栏输入：`\\wsl$\`
2. 或者在 WSL 中运行：`explorer.exe .`

### 在 WSL 中访问 Windows 文件

Windows 磁盘自动挂载在 `/mnt/` 目录下：

```bash
# 访问 C 盘
cd /mnt/c/

# 访问 D 盘
cd /mnt/d/

# 运行 Windows 程序
explorer.exe .
notepad.exe test.txt
```

### 从 Windows 访问 WSL 服务

```bash
# 在 WSL 中启动服务（如 Web 服务器）
python3 -m http.server 8080

# 在 Windows 浏览器中访问
http://localhost:8080
```

## 性能优化

### 1. 将项目放在 WSL 文件系统中

```bash
# 推荐：放在 WSL 的 home 目录
cd ~
mkdir projects
cd projects

# 不推荐：放在 /mnt/c/ 下（性能较差）
```

### 2. 配置内存限制

创建 `%UserProfile%\.wslconfig` 文件：

```ini
[wsl2]
memory=4GB
processors=4
localhostForwarding=true
```

### 3. 使用 WSLg（Windows 11）

Windows 11 自带 WSLg，支持 Linux 图形界面应用：

```bash
# 安装图形界面应用示例
sudo apt install -y gedit
gedit &  # 启动文本编辑器
```

## 学习路径建议

完成 WSL2 安装后，建议的学习路径：

1. **01-foundations/terminal-basics** - 熟悉终端基本操作
2. **03-core-syntax** - 学习 Shell 脚本语法
3. **05-practical-skills** - 掌握实用命令
4. **10-projects** - 通过实战项目巩固知识

## 下一步

安装完成后，进入 [核心语法](../../03-core-syntax/02-syntax/核心语法.md) 开始学习 Shell 脚本核心语法。

---

*最后更新：2026年7月23日*
