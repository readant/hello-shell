#!/bin/bash
# ===========================================
# 练习1：自我介绍脚本
# ===========================================

echo "=== 自我介绍 ==="
echo ""

# 读取用户信息
echo -n "请输入你的名字："
read name

echo -n "请输入你的年龄："
read age

echo -n "请输入你的爱好（用逗号分隔）："
read hobbies

echo ""
echo "============="
echo "你好！我是$name"
echo "我今年${age}岁"
echo "我的爱好是：$hobbies"
echo "============="
echo ""
echo "很高兴认识你！"
