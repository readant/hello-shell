#!/bin/bash
# ===========================================
# 快速安装脚本 - 搭建终端环境
# ===========================================
# 适用于 Ubuntu/Debian 系统
# ===========================================

set -e

echo "=== 终端环境快速安装 ==="
echo ""

# -------- 检测系统 --------
detect_os() {
    if [[ -f /etc/os-release ]]; then
        . /etc/os-release
        echo $ID
    else
        echo "unknown"
    fi
}

OS=$(detect_os)
echo "检测到系统: $OS"
echo ""

# -------- 安装函数 --------
install_if_missing() {
    local cmd=$1
    local package=${2:-$1}
    
    if ! command -v $cmd &> /dev/null; then
        echo "安装 $package..."
        sudo apt install -y $package
    else
        echo "$cmd 已安装"
    fi
}

# -------- 更新系统 --------
echo "=== 1. 更新系统 ==="
sudo apt update
sudo apt upgrade -y
echo ""

# -------- 安装基础工具 --------
echo "=== 2. 安装基础工具 ==="
install_if_missing vim vim
install_if_missing git git
install_if_missing curl curl
install_if_missing wget wget
install_if_missing htop htop
install_if_missing tmux tmux
install_if_missing tree tree
install_if_missing zip zip
install_if_missing unzip unzip
install_if_missing net-tools net-tools
install_if_missing build-essential build-essential
echo ""

# -------- 安装 Zsh --------
echo "=== 3. 安装 Zsh ==="
install_if_missing zsh zsh

# 设置默认 Shell
if [[ "$SHELL" != *"zsh"* ]]; then
    echo "设置 Zsh 为默认 Shell..."
    chsh -s $(which zsh)
    echo "请重新登录以生效"
fi
echo ""

# -------- 安装 Oh My Zsh --------
echo "=== 4. 安装 Oh My Zsh ==="
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
    echo "Oh My Zsh 已安装"
fi
echo ""

# -------- 安装 Zsh 插件 --------
echo "=== 5. 安装 Zsh 插件 ==="

# zsh-autosuggestions
if [[ ! -d "${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions" ]]; then
    echo "安装 zsh-autosuggestions..."
    git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
else
    echo "zsh-autosuggestions 已安装"
fi

# zsh-syntax-highlighting
if [[ ! -d "${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting" ]]; then
    echo "安装 zsh-syntax-highlighting..."
    git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
else
    echo "zsh-syntax-highlighting 已安装"
fi
echo ""

# -------- 配置 Oh My Zsh --------
echo "=== 6. 配置 Oh My Zsh ==="

# 备份原配置
if [[ -f ~/.zshrc ]]; then
    cp ~/.zshrc ~/.zshrc.backup
    echo "原配置已备份到 ~/.zshrc.backup"
fi

# 更新插件配置
if [[ -f ~/.zshrc ]]; then
    sed -i 's/plugins=(git)/plugins=(git docker zsh-autosuggestions zsh-syntax-highlighting z sudo)/' ~/.zshrc
    echo "插件配置已更新"
fi
echo ""

# -------- 安装 Starship --------
echo "=== 7. 安装 Starship ==="
if ! command -v starship &> /dev/null; then
    curl -sS https://starship.rs/install.sh | sh -s -- -y
else
    echo "Starship 已安装"
fi
echo ""

# -------- 配置 Starship --------
echo "=== 8. 配置 Starship ==="
mkdir -p ~/.config

cat > ~/.config/starship.toml << 'EOF'
format = """
$username\
$hostname\
$directory\
$git_branch\
$git_status\
$cmd_duration\
$line_break\
$character"""

[directory]
truncation_length = 3
truncate_to_repo = true

[git_branch]
symbol = " "

[cmd_duration]
min_time = 2_000
format = "took [$duration]($style) "

[character]
success_symbol = "[❯](green)"
error_symbol = "[❯](red)"
EOF

echo "Starship 配置已创建"
echo ""

# -------- 添加 Starship 到 Shell --------
echo "=== 9. 配置 Shell ==="

# 检查是否已有 Starship 配置
if ! grep -q "starship" ~/.zshrc 2>/dev/null; then
    echo '' >> ~/.zshrc
    echo '# Starship prompt' >> ~/.zshrc
    echo 'eval "$(starship init zsh)"' >> ~/.zshrc
    echo "Starship 已添加到 .zshrc"
fi
echo ""

# -------- 安装现代工具 --------
echo "=== 10. 安装现代工具（可选） ==="
echo "这些工具是可选的，按需安装"

# fzf
if ! command -v fzf &> /dev/null; then
    echo "安装 fzf..."
    git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
    ~/.fzf/install --all --no-bash --no-fish
fi

# 提示用户手动安装其他工具
echo ""
echo "其他推荐工具（手动安装）："
echo "  - ripgrep: sudo apt install ripgrep"
echo "  - fd-find: sudo apt install fd-find"
echo "  - bat: sudo apt install bat"
echo "  - exa: sudo apt install exa"
echo ""

# -------- 完成 --------
echo "========================================"
echo "安装完成！"
echo "========================================"
echo ""
echo "下一步："
echo "1. 重新打开终端（或运行 'source ~/.zshrc'）"
echo "2. 探索新的终端环境"
echo "3. 根据需要调整配置"
echo ""
echo "配置文件位置："
echo "  - Oh My Zsh: ~/.zshrc"
echo "  - Starship: ~/.config/starship.toml"
echo "  - tmux: ~/.tmux.conf"
echo "  - SSH: ~/.ssh/config"
echo ""
echo "享受你的新终端！"
