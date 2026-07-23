#!/bin/bash
# ===========================================
# 01-io-redirection.sh - 输入输出重定向
# ===========================================

echo "=== 重定向练习 ==="
echo ""

# -------- 基础重定向 --------
echo "1. 基础重定向"
echo "Hello World" > output.txt
echo "文件内容：$(cat output.txt)"
echo ""

# 追加
echo "第二行" >> output.txt
echo "追加后："
cat output.txt
echo ""

# -------- 错误重定向 --------
echo "2. 错误重定向"
ls /不存在的路径 2> error.log
echo "错误信息：$(cat error.log)"
echo ""

# 所有输出重定向
echo "3. 所有输出重定向"
ls /不存在的路径 &> all_output.log
echo "所有输出：$(cat all_output.log)"
echo ""

# -------- /dev/null --------
echo "4. 丢弃输出"
echo "这条会显示"
ls /不存在的路径 > /dev/null 2>&1
echo "这条也会显示（错误被丢弃）"
echo ""

# -------- Here Document --------
echo "5. Here Document"
cat << EOF
这是第一行
这是第二行
变量会被解析：$USER
EOF
echo ""

# 原样输出（不解析变量）
cat << 'EOF'
$USER 不会被解析
$HOME 也不会被解析
EOF
echo ""

# -------- 管道基础 --------
echo "6. 管道"
echo -e "3\n1\n4\n1\n5\n9\n2\n6" | sort -n | uniq
echo ""

echo "7. 统计行数"
echo -e "line1\nline2\nline3\nline4\nline5" | wc -l

# 清理
rm -f output.txt error.log all_output.log
