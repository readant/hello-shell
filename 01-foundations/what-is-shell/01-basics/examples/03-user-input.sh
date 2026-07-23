#!/bin/bash
# ===========================================
# 03-user-input.sh - 用户输入交互
# ===========================================

echo "=== 用户输入示例 ==="
echo ""

# 读取用户输入
echo -n "请输入你的姓名："
read name

echo -n "请输入你的年龄："
read age

echo -n "请输入你的城市："
read city

# 输出问候语
echo ""
echo "你好，${name}！"
echo "你今年 ${age} 岁，住在 ${city}。"
echo "欢迎开始 Shell 学习之旅！"

# 带提示的读取（更简洁）
echo ""
echo -n "你最喜欢的颜色是？"
read -p " " color
echo "很好！${color} 是个不错的选择。"
