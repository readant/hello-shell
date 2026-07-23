#!/bin/bash
# ===========================================
# 04-system-info.sh - 显示系统信息
# ===========================================

echo "=== 系统信息 ==="
echo ""

# 当前时间
echo "📅 当前时间：$(date)"
echo ""

# 用户信息
echo "👤 用户信息："
echo "   用户名：$USER"
echo "   主目录：$HOME"
echo "   Shell：$SHELL"
echo ""

# 工作目录
echo "📁 工作目录："
echo "   当前路径：$PWD"
echo ""

# 系统信息（跨平台）
echo "💻 系统信息："
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo "   系统：Linux"
    echo "   内核：$(uname -r)"
elif [[ "$OSTYPE" == "darwin"* ]]; then
    echo "   系统：macOS"
    echo "   版本：$(sw_vers -productVersion)"
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]]; then
    echo "   系统：Windows (Git Bash)"
    echo "   用户：$(whoami)"
fi
echo ""

# 磁盘使用情况
echo "💾 磁盘空间："
df -h / 2>/dev/null | tail -1 || echo "   无法获取磁盘信息"
