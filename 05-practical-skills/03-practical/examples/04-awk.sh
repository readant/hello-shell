#!/bin/bash
# ===========================================
# 04-awk.sh - 文本分析 awk
# ===========================================

echo "=== awk 练习 ==="
echo ""

# 创建测试数据
cat > students.txt << 'EOF'
张三 90 85 92
李四 78 88 95
王五 92 79 88
赵六 85 92 90
EOF

echo "学生成绩单："
cat students.txt
echo ""
echo "---"
echo ""

# -------- 基础打印 --------
echo "1. 打印所有内容"
awk '{print}' students.txt
echo ""

echo "2. 打印第一列（姓名）"
awk '{print $1}' students.txt
echo ""

echo "3. 打印第一列和第三列"
awk '{print $1, $3}' students.txt
echo ""

# -------- 条件过滤 --------
echo "4. 打印第三列大于90的学生"
awk '$3 > 90 {print $1, $3}' students.txt
echo ""

echo "5. 打印姓名以'李'开头的学生"
awk '/^李/ {print}' students.txt
echo ""

# -------- 内置变量 --------
echo "6. 显示行号 (NR)"
awk '{print NR, $0}' students.txt
echo ""

echo "7. 显示行号和列数"
awk '{print "行" NR, "有" NF "列"}' students.txt
echo ""

# -------- 计算 --------
echo "8. 计算每行总分"
awk '{sum=$2+$3+$4; print $1, "总分:", sum}' students.txt
echo ""

echo "9. 计算平均分"
awk '{sum=$2+$3+$4; avg=sum/3; print $1, "平均分:", avg}' students.txt
echo ""

echo "10. 计算所有学生第三列总分"
awk '{sum+=$3} END {print "第三列总分:", sum}' students.txt
echo ""

# -------- 格式化输出 --------
echo "11. 格式化输出"
awk '{printf "%-6s %3d %3d %3d\n", $1, $2, $3, $4}' students.txt
echo ""

# -------- 分隔符 --------
echo "12. 自定义分隔符"
echo "a:b:c:d" | awk -F: '{print $2}'
echo ""

# 清理
rm -f students.txt
