# Git Bash 安装与配置

> 在 Windows 上快速获得一个类 Linux 的 Shell 环境。

---

## 什么是 Git Bash

Git Bash 是随 Git for Windows 一起安装的终端模拟器，提供了 Bash Shell 环境。它不是完整的 Linux，但足够用来学习 Shell 脚本基础。

**优点：**

- 安装简单（装 Git 就有）
- 对 Windows 友好，能访问 Windows 文件系统
- 自带常用 Linux 命令（ls、grep、awk 等）

**局限：**

- 不是完整的 Linux 环境（没有 apt、systemd 等）
- 部分命令行为和 Linux 略有差异
- 文件路径使用 `/c/Users/...` 格式而非 `/home/...`

---

## 安装步骤

### 1. 下载

- 官网：<https://git-scm.com/download/win>
- 国内镜像：<https://registry.npmmirror.com/binary.html?path=git-for-windows/>

### 2. 安装

运行安装程序，关键选项：

- **选择组件**时确保勾选：
  - [x] Git Bash（默认已勾选）
  - [x] Add Git Bash Profile to Windows Terminal（推荐勾选）
- 其他选项保持默认即可

### 3. 验证安装

打开 Git Bash，运行：

```bash
bash --version
# 应该看到类似：GNU bash, version 5.x.x ...

git --version
# 应该看到类似：git version 2.x.x ...
```

---

## 基本使用

### 打开 Git Bash

- 方式一：开始菜单搜索 "Git Bash"
- 方式二：文件夹右键 → "Open Git Bash here"
- 方式三：Windows Terminal 中选择 Git Bash 配置文件

### 文件系统访问

```bash
# 访问 C 盘
cd /c/

# 访问用户目录
cd /c/Users/你的用户名/

# 访问桌面
cd /c/Users/你的用户名/Desktop/
```

### 运行脚本

```bash
# 方式一：直接用 bash 运行
bash script.sh

# 方式二：添加执行权限后运行
chmod +x script.sh
./script.sh
```

---

## 常见问题

### 问题 1：中文乱码

```bash
# 在 Git Bash 中设置编码
export LANG=zh_CN.UTF-8
```

### 问题 2：权限被拒绝 (Permission denied)

```bash
# 脚本没有执行权限，用 bash 直接运行
bash script.sh

# 或者添加执行权限
chmod +x script.sh
```

### 问题 3：行尾符问题

Windows 使用 CRLF（`\r\n`），Linux 使用 LF（`\n`）。Git Bash 会自动处理，但如果你遇到问题：

```bash
# 转换行尾符
dos2unix script.sh

# 或安装 dos2bianry 反向转换
unix2dos script.sh
```

### 问题 4：某些命令不存在

Git Bash 不是完整 Linux，部分命令可能缺失。解决方案：

- 用 Git Bash 自带的命令替代
- 安装 WSL2 获得完整 Linux 环境
- 参考 `02-environments/wsl2-setup/` 安装 WSL2

---

## Git Bash vs WSL2

| 特性 | Git Bash | WSL2 |
| ------ | ---------- | ------ |
| 安装难度 | 简单 | 略复杂 |
| Linux 兼容性 | 部分 | 完整 |
| 适合学习 Shell 基础 | 适合 | 更好 |
| 适合服务器部署 | 不适合 | 适合 |
| 文件访问 | 直接访问 Windows 文件 | 通过 /mnt/ 访问 |

**建议：** 先用 Git Bash 入门，觉得不够用了再装 WSL2。
