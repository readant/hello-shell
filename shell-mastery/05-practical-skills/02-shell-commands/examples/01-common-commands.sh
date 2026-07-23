#!/bin/bash
# ===========================================
# 01-common-commands.sh - 常用命令演示
# ===========================================

echo "=== 常用命令演示 ==="
echo ""

# 创建练习环境
TEMP_DIR=$(mktemp -d)
cd "$TEMP_DIR"
mkdir -p test/{a,b,c}
touch test/{a,b,c}/{file1,file2,file3}.txt

echo "练习目录：$TEMP_DIR"
echo ""

# -------- ls 命令 --------
echo "=== ls 命令 ==="
echo "基础列表："
ls test
echo ""

echo "详细列表："
ls -la test
echo ""

echo "按时间排序："
ls -lt test
echo ""

# -------- find 命令 --------
echo "=== find 命令 ==="
echo "查找所有 .txt 文件："
find test -name "*.txt"
echo ""

echo "查找所有目录："
find test -type d
echo ""

# -------- grep 命令 --------
echo "=== grep 命令 ==="
echo "创建测试文件："
echo -e "Hello World\nHello Shell\nThis is a test\nShell scripting" > test/grep-test.txt
cat test/grep-test.txt
echo ""

echo "搜索包含 'Hello' 的行："
grep "Hello" test/grep-test.txt
echo ""

echo "搜索并显示行号："
grep -n "Shell" test/grep-test.txt
echo ""

# -------- wc 命令 --------
echo "=== wc 命令 ==="
echo "统计文件信息："
wc test/grep-test.txt
echo ""

echo "只统计行数："
wc -l test/grep-test.txt
echo ""

# -------- 管道组合 --------
echo "=== 管道组合 ==="
echo "统计 .txt 文件数量："
find test -name "*.txt" | wc -l
echo ""

echo "按大小排序文件："
ls -lhS test/*.txt
echo ""

# 清理
cd /
rm -rf "$TEMP_DIR"
echo "练习完成！"
