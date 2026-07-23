#!/bin/bash
# ===========================================
# 01-strings.sh - 字符串操作详解
# ===========================================

echo "=== 字符串操作 ==="
echo ""

# 基础定义
str1="Hello"
str2="World"
str3="Hello, World!"

echo "str1 = $str1"
echo "str2 = $str2"
echo "str3 = $str3"
echo ""

# -------- 字符串拼接 --------
echo "=== 拼接 ==="
result="${str1} ${str2}!"
echo "拼接结果：$result"
echo ""

# -------- 字符串长度 --------
echo "=== 长度 ==="
echo "str3 的长度：${#str3}"
echo ""

# -------- 截取 --------
echo "=== 截取 ==="
echo "前5个字符：${str3:0:5}"
echo "从第7个开始：${str3:7}"
echo "从第7个开始取5个：${str3:7:5}"
echo ""

# -------- 查找替换 --------
echo "=== 替换 ==="
echo "把 World 替换为 Shell：${str3/World/Shell}"
echo "把所有 l 替换为 1：${str3//l/1}"
echo ""

# -------- 大小写转换（Bash 4+） --------
echo "=== 大小写转换 ==="
echo "转小写：${str1,,}"
echo "转大写：${str2^^}"
echo "首字母大写：${str1^}"
echo ""

# -------- 字符串比较 --------
echo "=== 比较 ==="
a="abc"
b="abd"
if [ "$a" = "$b" ]; then
    echo "$a 等于 $b"
elif [ "$a" \< "$b" ]; then
    echo "$a 小于 $b"
else
    echo "$a 大于 $b"
fi
