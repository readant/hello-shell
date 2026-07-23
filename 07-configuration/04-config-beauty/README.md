# 第四阶段：配置与美化

## 本阶段目标
- 理解 Shell 配置文件
- 安装和配置 Oh My Zsh / Starship
- 自定义提示符和主题
- 提升终端使用体验

---

## Shell 配置文件

### 加载顺序

**Bash**
```
/etc/profile
~/.bash_profile 或 ~/.bash_login 或 ~/.profile（找第一个存在）
~/.bashrc（交互式非登录 Shell）
~/.bash_logout（退出时）
```

**Zsh**
```
/etc/zshenv
~/.zshenv
~/.zprofile
~/.zshrc
~/.zlogin
~/.zlogout
```

### 配置文件位置

| 文件 | 用途 |
|------|------|
| `~/.bashrc` | Bash 每次打开终端时加载 |
| `~/.bash_profile` | Bash 登录时加载 |
| `~/.zshrc` | Zsh 每次打开终端时加载 |
| `~/.zprofile` | Zsh 登录时加载 |

### 常用配置项

```bash
# ~/.bashrc 或 ~/.zshrc

# 1. 设置别名
alias ll='ls -la'
alias gs='git status'
alias gp='git push'

# 2. 设置环境变量
export EDITOR=vim
export PATH=$PATH:$HOME/.local/bin

# 3. 自定义提示符
export PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '

# 4. 历史设置
export HISTSIZE=10000
export HISTFILESIZE=20000
export HISTCONTROL=ignoreboth

# 5. 补全设置
autoload -Uz compinit && compinit
```

---

## Oh My Zsh

### 安装

```bash
# 1. 安装 Zsh（如果没有）
# macOS
brew install zsh

# Ubuntu/Debian
sudo apt install zsh

# 2. 安装 Oh My Zsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# 3. 设置为默认 Shell
chsh -s $(which zsh)
```

### 主题配置

编辑 `~/.zshrc`：

```bash
# 使用内置主题
ZSH_THEME="robbyrussell"

# 或者其他主题
ZSH_THEME="agnoster"      # 简洁专业
ZSH_THEME="powerlevel10k" # 功能强大（需额外安装）
ZSH_THEME="pure"          # 极简美观
```

### 推荐插件

```bash
# 在 ~/.zshrc 中添加
plugins=(
    git                     # Git 别名和补全
    docker                  # Docker 补全
    zsh-autosuggestions     # 命令建议（需安装）
    zsh-syntax-highlighting # 语法高亮（需安装）
    z                       # 快速跳转目录
    sudo                    # 双击 ESC 添加 sudo
)

# 安装额外插件
# zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions

# zsh-syntax-highlighting
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
```

### 常用 Oh My Zsh 别名

```bash
# Git 别名（插件提供）
g       # git
gs      # git status
ga      # git add
gcm     # git commit -m
gp      # git push
gl      # git pull
gd      # git diff
gco     # git checkout

# 可以自己添加
alias update='sudo apt update && sudo apt upgrade'
alias ports='netstat -tulanp'
```

---

## Starship（跨平台推荐）

### 安装

```bash
# macOS
brew install starship

# Ubuntu/Debian
curl -sS https://starship.rs/install.sh | sh

# Windows (PowerShell)
Invoke-WebRequest "https://github.com/starship/starship/releases/latest/download/starship-x86_64-pc-windows-msvc.zip" -OutFile "starship.zip"
```

### 配置

在 `~/.bashrc` 或 `~/.zshrc` 末尾添加：

```bash
# Bash
eval "$(starship init bash)"

# Zsh
eval "$(starship init zsh)"
```

创建配置文件 `~/.config/starship.toml`：

```toml
# 简洁配置
format = """
$username\
$hostname\
$directory\
$git_branch\
$git_status\
$nodejs\
$rust\
$python\
$cmd_duration\
$line_break\
$character"""

# 目录配置
[directory]
truncation_length = 3
truncate_to_repo = true

# Git 配置
[git_branch]
symbol = " "

[git_status]
format = '([\[$all_status$ahead_behind\]]($style) )'

# 命令耗时
[cmd_duration]
min_time = 2_000
format = "took [$duration]($style) "
```

---

## 自定义提示符

### Bash 提示符

```bash
# 基础格式
PS1="\u@\h:\w\$ "

# 带颜色
PS1="\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ "

# 完整配置（放在 .bashrc）
__git_ps1_branch() {
    git branch 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ (\1)/'
}
PS1="\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[33m\]\$(__git_ps1_branch)\[\033[00m\]\$ "
```

### Zsh 提示符

```bash
# 使用主题变量
PROMPT='%F{green}%n@%m%f:%F{blue}%~%f%F{yellow}$(__git_ps1)%f%F{red}%#%f '
```

---

## 终端美化工具

### 跨平台

| 工具 | 功能 |
|------|------|
| **Starship** | 跨平台提示符，配置简单 |
| **Oh My Zsh** | Zsh 框架，插件丰富 |
| **Powerlevel10k** | Zsh 主题，功能强大 |

### macOS 专属

| 工具 | 功能 |
|------|------|
| **iTerm2** | 强大的终端模拟器 |
| **Homebrew** | 包管理器 |

### Windows 专属

| 工具 | 功能 |
|------|------|
| **Windows Terminal** | 微软官方终端 |
| **Oh My Posh** | Windows 提示符美化 |

---

## 动手练习

### 练习1：设置常用别名

```bash
# 编辑 ~/.bashrc 或 ~/.zshrc
vim ~/.bashrc

# 添加这些别名
alias ll='ls -la'
alias ..='cd ..'
alias ...='cd ../..'
alias grep='grep --color=auto'

# 重新加载
source ~/.bashrc
```

### 练习2：安装 Oh My Zsh

```bash
# 按照上面的步骤安装
# 安装后探索可用的插件和主题
ls ~/.oh-my-zsh/plugins/
ls ~/.oh-my-zsh/themes/
```

---

## 自测清单

- [ ] 我知道配置文件在哪（.bashrc / .zshrc）
- [ ] 我能添加自定义别名
- [ ] 我能安装 Oh My Zsh
- [ ] 我能切换主题和启用插件
- [ ] 我能自定义提示符

---

## 下一步

完成本阶段后，进入 [05-tmux](../05-tmux/) 学习多任务管理。
