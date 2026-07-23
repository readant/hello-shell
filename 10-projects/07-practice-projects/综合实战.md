# 第七阶段：综合实战

## 本阶段目标
- 整合所有学到的知识
- 搭建个人开发环境
- 配置远程服务器
- 编写效率脚本

---

## 实战项目列表

### 项目1：搭建个人终端环境

**目标：** 配置一个美观高效的终端环境

**步骤：**
1. 安装 Windows Terminal / iTerm2
2. 安装 Zsh 和 Oh My Zsh
3. 配置 Starship 提示符
4. 安装常用插件
5. 设置别名和快捷键

**产出：** 配置文件和截图

---

### 项目2：配置远程服务器

**目标：** 安全地配置一台远程服务器

**步骤：**
1. SSH 密钥登录配置
2. 禁用密码登录
3. 安装 tmux
4. 配置 Shell 环境
5. 安装常用工具

**产出：** 配置脚本

---

### 项目3：编写效率脚本

**目标：** 用脚本自动化日常任务

**脚本示例：**

```bash
#!/bin/bash
# quick-setup.sh - 快速搭建开发环境

echo "开始配置开发环境..."

# 1. 更新系统
sudo apt update && sudo apt upgrade -y

# 2. 安装基础工具
sudo apt install -y \
    vim \
    git \
    curl \
    wget \
    htop \
    tmux \
    tree \
    zip \
    unzip

# 3. 安装 Zsh
sudo apt install -y zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

# 4. 安装 Node.js
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt install -y nodejs

# 5. 安装 Docker
curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker $USER

echo "配置完成！请重启终端或运行 'newgrp docker'"
```

---

### 项目4：搭建个人服务器

**目标：** 在云端搭建自己的服务器

**步骤：**
1. 购买云服务器（AWS/阿里云/腾讯云）
2. SSH 连接配置
3. 基础安全配置
4. 安装 Web 服务器（Nginx）
5. 部署简单网站

---

### 项目5：配置 Git 工作流

**目标：** 配置高效的 Git 工作环境

**步骤：**

```bash
# 1. 配置 Git
git config --global user.name "Your Name"
git config --global user.email "your@email.com"

# 2. 配置 SSH 到 GitHub
ssh-keygen -t ed25519 -C "your@email.com"
# 添加公钥到 GitHub

# 3. 常用 Git 别名
git config --global alias.st status
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.ci commit
git config --global alias.lg "log --oneline --graph --all"

# 4. 设置默认分支名
git config --global init.defaultBranch main
```

---

## 效率工具推荐

### 终端增强

| 工具 | 功能 |
|------|------|
| **fzf** | 模糊查找 |
| **ripgrep** | 更快的 grep |
| **fd** | 更友好的 find |
| **bat** | 增强版 cat |
| **exa** | 增强版 ls |
| **zoxide** | 智能 cd |

### 安装方法

```bash
# fzf
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install

# ripgrep
sudo apt install ripgrep

# fd
sudo apt install fd-find

# bat
sudo apt install bat

# exa
sudo apt install exa

# zoxide
curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
```

### 使用示例

```bash
# fzf - 模糊查找文件
vim $(fzf)
cat $(fzf)

# fzf - 搜索历史
history | fzf

# exa - 增强 ls
exa -la
exa --tree

# bat - 增强 cat
bat file.txt
```

---

## 学习检查清单

### 第一阶段：终端基础
- [ ] 理解终端、Shell、命令行的区别
- [ ] 能够导航文件系统
- [ ] 能够创建文件和目录

### 第二阶段：常用命令
- [ ] 掌握文件操作命令（ls, cp, mv, rm）
- [ ] 掌握内容查看命令（cat, less, head, tail）
- [ ] 掌握搜索命令（grep, find）
- [ ] 能够使用管道组合命令

### 第三阶段：快捷键
- [ ] 掌握光标移动快捷键
- [ ] 掌握编辑快捷键
- [ ] 掌握历史搜索快捷键

### 第四阶段：配置美化
- [ ] 知道配置文件位置
- [ ] 能够安装 Oh My Zsh
- [ ] 能够自定义提示符

### 第五阶段：tmux
- [ ] 能够创建和管理会话
- [ ] 能够使用窗口和面板
- [ ] 知道如何配置 tmux

### 第六阶段：SSH
- [ ] 能够生成和使用 SSH 密钥
- [ ] 能够配置免密登录
- [ ] 知道 SSH 配置文件的用法

### 第七阶段：综合实战
- [ ] 能够搭建个人开发环境
- [ ] 能够编写自动化脚本

---

## 继续学习

完成本教程后，可以继续深入学习：

### Shell 脚本
- 变量、条件、循环
- 函数和模块化
- 错误处理
- 自动化脚本

### Linux 系统管理
- 进程管理
- 服务管理
- 网络配置
- 安全加固

### DevOps 工具
- Docker
- CI/CD
- Kubernetes
- 云服务

---

## 推荐资源

- [The Linux Command Line](https://linuxcommand.org/tlcl.php) - 免费电子书
- [Linux Journey](https://linuxjourney.com/) - 互动学习
- [OverTheWire: Bandit](https://overthewire.org/wargames/bandit/) - 游戏化学习
- [Exercism](https://exercism.org/tracks/bash) - 编程练习

---

恭喜你完成了终端学习之旅！继续实践，你会越来越熟练。
