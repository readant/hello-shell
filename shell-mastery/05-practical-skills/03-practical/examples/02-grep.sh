#!/bin/bash
# ===========================================
# 02-grep.sh - 文本搜索 grep
# ===========================================

echo "=== grep 练习 ==="
echo ""

# 创建测试文件
cat > test.txt << 'EOF'
Hello World
Hello Shell
This is a test
Shell scripting is fun
Learning Shell is easy
bash is powerful
Hello bash
EOF

echo "测试文件内容："
cat test.txt
echo ""
echo "---"
echo ""

# -------- 基础搜索 --------
echo "1. 基础搜索"
grep "Hello" test.txt
echo ""

# 忽略大小写
echo "2. 忽略大小写 (-i)"
grep -i "hello" test.txt
echo ""

# 显示行号
echo "3. 显示行号 (-n)"
grep -n "Shell" test.txt
echo ""

# 反向匹配
echo "4. 反向匹配 (-v)"
grep -v "Shell" test.txt
echo ""

# 统计匹配数
echo "5. 统计匹配数 (-c)"
echo "包含 'Hello' 的行数：$(grep -c "Hello" test.txt)"
echo ""

# 只显示匹配的词
echo "6. 只显示匹配词 (-o)"
grep -o "Shell" test.txt
echo ""

# 递归搜索
echo "7. 递归搜索 (-r)"
echo "当前目录下包含 'test' 的文件："
grep -r "test" . --include="*.sh" -l 2>/dev/null
echo ""

# 正则匹配
echo "8. 正则匹配"
echo "以 'Shell' 开头的行："
grep "^Shell" test.txt
echo ""

echo "以 'fun' 结尾的行："
grep "fun$" test.txt
echo ""

# 多个模式
echo "9. 多个模式 (-E)"
grep -E "Hello|bash" test.txt
echo ""

# 清理
rm -f test.txt
