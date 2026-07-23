#!/bin/bash
# ===========================================
# 03-sed.sh - 流编辑器 sed
# ===========================================

echo "=== sed 练习 ==="
echo ""

# 创建测试文件
cat > test.txt << 'EOF'
Hello World
This is line 2
Shell scripting
Line 4 here
Final line
EOF

echo "原始文件："
cat test.txt
echo ""
echo "---"
echo ""

# -------- 替换 --------
echo "1. 替换每行第一个匹配"
sed 's/line/Line/' test.txt
echo ""

echo "2. 替换所有匹配 (g)"
sed 's/Line/LINE/g' test.txt
echo ""

echo "3. 忽略大小写替换"
sed 's/hello/Hi/I' test.txt
echo ""

# -------- 删除 --------
echo "4. 删除指定行"
sed '2d' test.txt
echo ""

echo "5. 删除包含关键词的行"
sed '/Shell/d' test.txt
echo ""

echo "6. 删除空行"
echo -e "line1\n\nline2\n\nline3" | sed '/^$/d'
echo ""

# -------- 插入/追加 --------
echo "7. 在第2行后插入"
sed '2a\--- 新插入的行 ---' test.txt
echo ""

echo "8. 在第1行前插入"
sed '1i\=== 文件开头 ===' test.txt
echo ""

# -------- 打印特定行 --------
echo "9. 打印第2-4行"
sed -n '2,4p' test.txt
echo ""

# -------- 直接修改文件 (-i) --------
echo "10. 直接修改文件"
cp test.txt test_backup.txt
sed -i 's/World/Shell世界/' test.txt
echo "修改后："
cat test.txt
echo ""

# 恢复
mv test_backup.txt test.txt

# -------- 组合使用 --------
echo "11. 组合操作"
sed -e 's/Hello/Hi/' -e 's/World/There/' test.txt
echo ""

# 清理
rm -f test.txt test_backup.txt
