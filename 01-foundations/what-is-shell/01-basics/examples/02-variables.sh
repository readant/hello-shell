#!/bin/bash
# ===========================================
# 02-variables.sh - 变量基础
# ===========================================

# -------- 变量定义 --------
# 注意：等号两边不能有空格！
name="Shell学习者"
age=1
language="Bash"

echo "姓名：$name"
echo "学习天数：$age"
echo "脚本语言：$language"

# -------- 内置变量 --------
echo ""
echo "=== 内置变量 ==="
echo "当前用户：$USER"
echo "主目录：$HOME"
echo "当前路径：$PWD"
echo "Shell类型：$SHELL"
echo "脚本文件名：$0"
echo "所有参数：$*"

# -------- 变量运算 --------
echo ""
echo "=== 变量运算 ==="
a=10
b=3
echo "a = $a, b = $b"
echo "加法：$((a + b))"
echo "减法：$((a - b))"
echo "乘法：$((a * b))"
echo "除法：$((a / b))"
echo "取余：$((a % b))"

# -------- 字符串长度 --------
echo ""
echo "=== 字符串操作 ==="
text="Hello Shell"
echo "字符串：$text"
echo "长度：${#text}"
echo "截取前5个字符：${text:0:5}"
echo "从第6个开始：${text:6}"
