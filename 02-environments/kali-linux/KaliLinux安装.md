# Kali Linux 虚拟机安装指南

> 在 Windows 上通过虚拟机安装 Kali Linux，为安全测试和渗透测试学习提供标准环境。

## 什么是 Kali Linux？

Kali Linux 是基于 Debian 的 Linux 发行版，专为数字取证和渗透测试而设计。它包含：

- **600+ 安全工具**：渗透测试、安全审计、逆向工程等
- **预配置环境**：开箱即用的安全测试平台
- **多平台支持**：可运行在虚拟机、物理机、WSL2、Docker 中
- **社区支持**：活跃的开发者和用户社区

## 前置条件

- Windows 10/11 64 位
- 至少 8GB RAM（推荐 16GB）
- 至少 50GB 可用磁盘空间
- 支持虚拟化的 CPU（Intel VT-x 或 AMD-V）
- 虚拟化软件（VirtualBox 或 VMware Workstation Player）

## 安装步骤

### 步骤 1：安装虚拟化软件

#### 选项 A：VirtualBox（免费）

1. 下载 VirtualBox：<https://www.virtualbox.org/wiki/Downloads>
2. 运行安装程序，按默认设置安装
3. 安装完成后重启电脑

#### 选项 B：VMware Workstation Player（个人使用免费）

1. 下载 VMware Workstation Player：<https://www.vmware.com/products/workstation-player.html>
2. 运行安装程序，按默认设置安装
3. 安装完成后重启电脑

### 步骤 2：下载 Kali Linux 镜像

1. 访问 Kali Linux 官网：<https://www.kali.org/get-kali/>
2. 选择 **"Virtual Machines"** 选项卡
3. 下载 **"Kali Linux 64-bit (VirtualBox/VMware)"** 预构建镜像
   - 文件名通常为：`kali-linux-2024.x-virtualbox-amd64.7z` 或类似
   - 文件大小约 3-4GB

### 步骤 3：导入虚拟机

#### VirtualBox 导入步骤

1. 解压下载的 `.7z` 文件
2. 打开 VirtualBox，点击 **"导入虚拟电脑"**
3. 选择解压后的 `.ovf` 文件
4. 设置虚拟机名称和存储路径
5. 点击 **"导入"**，等待完成

#### VMware 导入步骤

1. 解压下载的 `.7z` 文件
2. 打开 VMware Workstation Player
3. 点击 **"打开虚拟机"**
4. 选择解压后的 `.vmx` 文件
5. 点击 **"播放虚拟机"**

### 步骤 4：配置虚拟机

#### 推荐配置

| 资源 | 推荐配置 | 最低配置 |
| ------ | ---------- | ---------- |
| CPU | 4 核 | 2 核 |
| 内存 | 4GB | 2GB |
| 硬盘 | 50GB | 20GB |
| 网络 | 桥接模式 | NAT 模式 |

#### VirtualBox 配置步骤

1. 选中虚拟机，点击 **"设置"**
2. **系统 → 处理器**：设置为 2-4 核
3. **系统 → 加速**：勾选 **"启用 VT-x/AMD-V"** 和 **"启用嵌套 VT-x/AMD-V"**
4. **显示 → 显存**：设置为 128MB
5. **存储**：添加虚拟硬盘，大小 50GB
6. **网络**：选择 **"桥接网卡"** 或 **"NAT 网络"**

#### VMware 配置步骤

1. 选中虚拟机，点击 **"编辑虚拟机设置"**
2. **处理器**：设置为 2-4 核
3. **内存**：设置为 4096MB
4. **硬盘**：扩展磁盘大小到 50GB
5. **网络适配器**：选择 **"桥接模式"** 或 **"NAT 模式"**

### 步骤 5：启动并配置 Kali Linux

1. 启动虚拟机
2. 使用默认凭据登录：
   - 用户名：`kali`
   - 密码：`kali`
3. 立即修改密码：

   ```bash
   passwd
   ```

### 步骤 6：更新系统

```bash
# 更新包列表
sudo apt update

# 升级所有包
sudo apt full-upgrade -y

# 清理不需要的包
sudo apt autoremove -y
```

## 基本配置

### 1. 安装 VirtualBox Guest Additions（VirtualBox 用户）

```bash
# 安装依赖
sudo apt install -y build-essential dkms linux-headers-$(uname -r)

# 挂载 Guest Additions 光盘
# 虚拟机菜单 → 设备 → 安装增强功能

# 运行安装程序
cd /media/$USER/VBox_GAs_*/
sudo ./VBoxLinuxAdditions.run

# 重启虚拟机
sudo reboot
```

### 2. 配置共享文件夹

#### VirtualBox

1. 虚拟机菜单 → 设备 → 共享文件夹 → 共享文件夹设置
2. 添加共享文件夹，选择 Windows 上的目录
3. 在 Kali 中挂载：

   ```bash
   sudo mkdir /mnt/shared
   sudo mount -t vboxsf shared /mnt/shared
   ```

#### VMware

1. 虚拟机菜单 → 设置 → 选项 → 共享文件夹
2. 启用共享文件夹，添加 Windows 目录
3. 在 Kali 中访问：

   ```bash
   ls /mnt/hgfs/
   ```

### 3. 配置网络

#### 桥接模式（推荐）

桥接模式让虚拟机获得独立的 IP 地址，像物理机一样接入网络。

```bash
# 查看 IP 地址
ip addr show

# 测试网络连接
ping google.com
```

#### NAT 模式

NAT 模式让虚拟机通过主机访问网络，但外部无法直接访问虚拟机。

```bash
# 测试网络连接
ping google.com
```

### 4. 安装常用工具

```bash
# 基础工具
sudo apt install -y curl wget git vim nano htop

# 开发工具
sudo apt install -y build-essential python3 python3-pip nodejs npm

# 网络工具
sudo apt install -y nmap netcat-traditional wireshark

# 安全工具（Kali 已预装，可按需更新）
sudo apt install -y metasploit-framework burp-suite nikto
```

### 5. 配置 SSH

```bash
# 启动 SSH 服务
sudo systemctl enable ssh
sudo systemctl start ssh

# 生成 SSH 密钥
ssh-keygen -t ed25519

# 从 Windows 连接
ssh kali@192.168.1.xxx  # 替换为 Kali 的 IP 地址
```

## Kali Linux 常用命令

### 系统管理

```bash
# 更新系统
sudo apt update && sudo apt full-upgrade

# 查看系统信息
uname -a
cat /etc/os-release

# 查看磁盘使用
df -h

# 查看内存使用
free -h

# 查看进程
ps aux
top
```

### 文件操作

```bash
# 查找文件
find / -name "filename"
locate filename

# 查看文件内容
cat file.txt
less file.txt
head -n 10 file.txt
tail -n 10 file.txt

# 搜索文本
grep "pattern" file.txt
```

### 网络操作

```bash
# 查看网络接口
ip addr show

# 测试连接
ping google.com

# 扫描端口
nmap 192.168.1.1

# 下载文件
wget https://example.com/file.txt
curl -O https://example.com/file.txt
```

## 安全注意事项

1. **仅在授权的环境中进行测试**：未经授权的渗透测试是违法的
2. **使用 NAT 或主机-only 网络**：避免虚拟机对外部网络造成影响
3. **定期更新系统**：保持安全工具和系统最新
4. **备份重要数据**：虚拟机可能会出现意外情况

## 常见问题

### 问题 1：虚拟机启动失败

**可能原因**：

- 虚拟化未启用
- 与其他虚拟化软件冲突

**解决方案**：

1. 检查 BIOS 中虚拟化是否启用
2. 卸载其他虚拟化软件（如 Hyper-V）
3. 以管理员身份运行虚拟化软件

### 问题 2：网络连接问题

**解决方案**：

```bash
# 检查网络服务
sudo systemctl status networking

# 重启网络服务
sudo systemctl restart networking

# 检查网络配置
cat /etc/network/interfaces
```

### 问题 3：分辨率太小

**解决方案**：

1. 安装 Guest Additions（VirtualBox）
2. 或安装 open-vm-tools（VMware）：

   ```bash
   sudo apt install -y open-vm-tools-desktop
   sudo reboot
   ```

### 问题 4：共享文件夹无法访问

**解决方案**：

```bash
# 检查用户是否在 vboxsf 组中
groups

# 添加用户到 vboxsf 组
sudo usermod -aG vboxsf $USER

# 注销并重新登录
```

## 学习路径建议

完成 Kali Linux 安装后，建议的学习路径：

1. **01-foundations/terminal-basics** - 熟悉终端基本操作
2. **03-core-syntax** - 学习 Shell 脚本语法
3. **10-projects** - 通过实战项目巩固知识
4. **安全工具学习** - 探索 Kali 预装的安全工具

## 下一步

配置完成后，进入 [终端基础](../../01-foundations/terminal-basics/01-terminal-basics/终端基础.md) 开始学习终端基本操作。

---

*最后更新：2026年7月23日*
