# 安装问题解决方案

> 解决 Shell 学习过程中常见的环境安装问题，包括 WSL2、Kali Linux、PowerShell 等。

## WSL2 安装问题

### 问题 1：找不到安装包 `wsl.2.6.3.0.x64.msi`

**错误信息**：
```
The feature you are trying to use is on a network resource that is unavailable.
```

**原因**：
- Windows 更新后 WSL 组件损坏
- 网络问题导致无法下载安装包
- 临时文件被清理

**解决方案**：

#### 方案 A：指定本地缓存路径

1. 在错误对话框的 "Use source" 框中输入：
   ```
   C:\Users\你的用户名\AppData\Local\Temp\
   ```
2. 点击 "Browse" 手动查找安装包
3. 如果找不到，尝试方案 B

#### 方案 B：重新下载安装包

1. 访问微软官方下载页面：https://aka.ms/wsl2kernel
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

#### 方案 E：完全卸载并重新安装

```powershell
# 1. 卸载 WSL
dism.exe /online /disable-feature /featurename:Microsoft-Windows-Subsystem-Linux /norestart
dism.exe /online /disable-feature /featurename:VirtualMachinePlatform /norestart

# 2. 重启电脑
Restart-Computer

# 3. 重新启用 WSL
dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart

# 4. 重启电脑
Restart-Computer

# 5. 重新安装 WSL
wsl --install
```

### 问题 2：虚拟化未启用

**错误信息**：
```
WslRegisterDistribution failed with error: 0x80370102
```

**原因**：
- BIOS 中虚拟化未启用
- Hyper-V 与其他虚拟化软件冲突

**解决方案**：

#### 检查虚拟化是否启用

1. 打开任务管理器（Ctrl + Shift + Esc）
2. 切换到 "性能" 选项卡
3. 点击 "CPU"
4. 查看右侧 "虚拟化" 是否显示 "已启用"

#### 在 BIOS 中启用虚拟化

1. 重启电脑，进入 BIOS（通常是 F2、F10、Del 键，具体取决于主板）
2. 找到以下选项之一：
   - Intel: **Intel Virtualization Technology** 或 **VT-x**
   - AMD: **SVM Mode** 或 **AMD-V**
3. 启用它
4. 保存并退出 BIOS

#### 禁用 Hyper-V（如果需要）

```powershell
# 以管理员身份运行
dism.exe /online /disable-feature /featurename:Hyper-V-All /norestart
```

### 问题 3：安装后无法启动 Ubuntu

**错误信息**：
```
WslRegisterDistribution failed with error: 0x800701bc
```

**原因**：
- WSL2 内核未安装
- WSL 版本设置不正确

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

**原因**：
- DNS 配置问题
- 防火墙阻止
- 网络适配器配置问题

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

4. **重启 WSL**：
   ```powershell
   wsl --shutdown
   wsl
   ```

### 问题 5：文件权限问题

**症状**：在 WSL 和 Windows 之间复制文件时出现权限问题

**原因**：
- Windows 和 Linux 文件系统权限模型不同
- 默认权限设置不兼容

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

3. **修改文件权限**：
   ```bash
   # 修改文件权限
   chmod 755 script.sh
   
   # 修改所有者
   sudo chown $USER:$USER file.txt
   ```

## Kali Linux 虚拟机安装问题

### 问题 1：虚拟机启动失败

**可能原因**：
- 虚拟化未启用
- 与其他虚拟化软件冲突
- 虚拟机配置不正确

**解决方案**：

1. **检查虚拟化是否启用**（参考 WSL2 问题 2）
2. **卸载其他虚拟化软件**：
   - 卸载 Hyper-V（如果不需要）
   - 卸载其他虚拟机软件
3. **以管理员身份运行虚拟化软件**
4. **检查虚拟机配置**：
   - 确保 CPU 和内存分配足够
   - 确保硬盘空间充足

### 问题 2：网络连接问题

**症状**：Kali Linux 无法访问外网

**解决方案**：

1. **检查网络模式**：
   - 桥接模式：确保主机网络正常
   - NAT 模式：检查虚拟网络适配器

2. **重启网络服务**：
   ```bash
   sudo systemctl restart networking
   ```

3. **检查网络配置**：
   ```bash
   cat /etc/network/interfaces
   ```

4. **手动配置 IP**：
   ```bash
   sudo nano /etc/network/interfaces
   ```
   添加：
   ```
   auto eth0
   iface eth0 inet dhcp
   ```

### 问题 3：分辨率太小

**解决方案**：

1. **安装 Guest Additions（VirtualBox）**：
   ```bash
   sudo apt install -y build-essential dkms linux-headers-$(uname -r)
   # 虚拟机菜单 → 设备 → 安装增强功能
   sudo ./VBoxLinuxAdditions.run
   sudo reboot
   ```

2. **安装 open-vm-tools（VMware）**：
   ```bash
   sudo apt install -y open-vm-tools-desktop
   sudo reboot
   ```

3. **手动设置分辨率**：
   ```bash
   # VirtualBox
   VBoxManage setextradata "VM Name" CustomVideoMode1 1920x1080x32
   
   # VMware
   # 虚拟机设置 → 显示 → 监视器 → 指定监视器设置
   ```

### 问题 4：共享文件夹无法访问

**解决方案**：

1. **检查用户是否在 vboxsf 组中（VirtualBox）**：
   ```bash
   groups
   ```

2. **添加用户到 vboxsf 组**：
   ```bash
   sudo usermod -aG vboxsf $USER
   ```

3. **注销并重新登录**

4. **手动挂载共享文件夹**：
   ```bash
   sudo mkdir /mnt/shared
   sudo mount -t vboxsf shared /mnt/shared
   ```

## PowerShell 安装问题

### 问题 1：脚本无法运行

**错误信息**：
```
无法加载文件，因为在此系统上禁止运行脚本
```

**解决方案**：

```powershell
# 以管理员身份运行 PowerShell

# 查看当前策略
Get-ExecutionPolicy

# 设置当前用户的执行策略
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### 问题 2：中文乱码

**解决方案**：

在 PowerShell Profile 中添加：
```powershell
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8
chcp 65001
```

### 问题 3：命令找不到

**解决方案**：

1. **检查 PATH 环境变量**：
   ```powershell
   $env:PATH -split ";"
   ```

2. **添加路径到 PATH**：
   ```powershell
   $env:PATH += ";C:\new\path"
   ```

3. **永久添加到 PATH**：
   - 右键点击 "此电脑" → "属性" → "高级系统设置"
   - 点击 "环境变量"
   - 在 "用户变量" 或 "系统变量" 中找到 "Path"
   - 添加新路径

## Git Bash 安装问题

### 问题 1：安装后无法使用

**解决方案**：

1. **重新安装 Git**：
   - 下载最新版本：https://git-scm.com/download/win
   - 安装时确保勾选 "Add to PATH"

2. **手动添加到 PATH**：
   ```
   C:\Program Files\Git\bin
   C:\Program Files\Git\cmd
   ```

### 问题 2：中文乱码

**解决方案**：

1. 右键点击 Git Bash 窗口标题
2. 选择 "Options"
3. 在 "Text" 选项卡中设置编码为 UTF-8

## 通用故障排除步骤

### 1. 检查系统要求

- 确保操作系统版本符合要求
- 确保有足够的磁盘空间
- 确保有足够的内存

### 2. 以管理员身份运行

很多安装问题可以通过以管理员身份运行安装程序解决。

### 3. 查看错误日志

- Windows 事件查看器：`eventvwr.msc`
- WSL 日志：`%LOCALAPPDATA%\Packages\MicrosoftCorporationII.WindowsSubsystemForLinux_8wekyb3d8bbwe\LocalState`

### 4. 搜索错误信息

将错误信息复制到搜索引擎中搜索，通常能找到解决方案。

### 5. 重置环境

如果所有方法都失败，可以尝试完全卸载并重新安装。

## 获取帮助

如果以上方法都无法解决问题，可以：

1. **查看官方文档**：
   - WSL2: https://docs.microsoft.com/en-us/windows/wsl/
   - Kali Linux: https://www.kali.org/docs/
   - PowerShell: https://docs.microsoft.com/en-us/powershell/

2. **社区支持**：
   - Stack Overflow
   - GitHub Issues
   - 相关论坛和社区

3. **提交 Issue**：
   如果是在本学习项目中遇到的问题，请在 GitHub 上提交 Issue。

---

*最后更新：2026年7月23日*