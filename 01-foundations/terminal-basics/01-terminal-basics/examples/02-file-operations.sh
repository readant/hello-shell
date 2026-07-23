#!/bin/bash
# ===========================================
# 02-file-operations.sh - 文件操作基础
# ===========================================

echo "=== 文件操作练习 ==="
echo ""

# 创建临时目录
TEMP_DIR=$(mktemp -d)
cd "$TEMP_DIR"
echo "练习目录：$TEMP_DIR"
echo ""

# -------- 创建目录 --------
echo "1. 创建目录结构"
mkdir -p projects/src projects/docs
mkdir -p config
echo "目录结构："
find . -type d | sort
echo ""

# -------- 创建文件 --------
echo "2. 创建文件"
touch projects/src/main.sh
touch projects/src/utils.sh
touch projects/docs/README.md
touch config/settings.conf
echo "文件列表："
ls -R
echo ""

# -------- 复制文件 --------
echo "3. 复制文件"
cp projects/src/main.sh projects/src/main_backup.sh
echo "复制后："
ls projects/src/
echo ""

# -------- 移动/重命名 --------
echo "4. 移动/重命名"
mv projects/src/main_backup.sh projects/main.sh
echo "移动后："
ls projects/
echo ""

# -------- 查看文件 --------
echo "5. 查看文件"
echo "Hello, Terminal!" > projects/hello.txt
echo "This is a test file." >> projects/hello.txt
echo "第三行内容。" >> projects/hello.txt

echo "cat 显示："
cat projects/hello.txt
echo ""

echo "head 显示前2行："
head -n 2 projects/hello.txt
echo ""

echo "tail 显示最后1行："
tail -n 1 projects/hello.txt
echo ""

# -------- 文件信息 --------
echo "6. 文件信息"
ls -l projects/hello.txt
echo "文件大小：$(wc -c < projects/hello.txt) 字节"
echo "行数：$(wc -l < projects/hello.txt) 行"
echo ""

# -------- 删除 --------
echo "7. 清理"
cd /
rm -rf "$TEMP_DIR"
echo "已删除临时目录"
