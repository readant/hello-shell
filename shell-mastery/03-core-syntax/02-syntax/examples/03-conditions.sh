#!/bin/bash
# ===========================================
# 03-conditions.sh - 条件判断
# ===========================================

echo "=== 条件判断练习 ==="
echo ""

# -------- 基础 if-else --------
echo "1. 基础 if-else"
age=20
if [ $age -ge 18 ]; then
    echo "   你已成年，可以进入！"
else
    echo "   你还未成年，不能进入！"
fi
echo ""

# -------- if-elif-else --------
echo "2. 多条件判断"
score=85
if [ $score -ge 90 ]; then
    grade="优秀"
elif [ $score -ge 80 ]; then
    grade="良好"
elif [ $score -ge 60 ]; then
    grade="及格"
else
    grade="不及格"
fi
echo "   分数：$score，等级：$grade"
echo ""

# -------- 字符串比较 --------
echo "3. 字符串比较"
password="secret123"
input="secret123"
if [ "$password" = "$input" ]; then
    echo "   密码正确！"
else
    echo "   密码错误！"
fi
echo ""

# -------- 文件测试 --------
echo "4. 文件测试"
test_file="test.txt"
echo "创建测试文件..."
touch $test_file

if [ -f "$test_file" ]; then
    echo "   $test_file 是普通文件"
fi

if [ -w "$test_file" ]; then
    echo "   $test_file 可写"
fi

if [ -s "$test_file" ]; then
    echo "   $test_file 非空"
else
    echo "   $test_file 为空"
fi

# 清理
rm -f $test_file
echo ""

# -------- 逻辑组合 --------
echo "5. 逻辑组合"
x=15
if [ $x -gt 10 ] && [ $x -lt 20 ]; then
    echo "   $x 在 10 到 20 之间"
fi

if [ $x -lt 5 ] || [ $x -gt 10 ]; then
    echo "   $x 小于5 或 大于10"
fi
echo ""

# -------- 三元运算符 --------
echo "6. 条件赋值"
num=42
parity="偶数"
[ $((num % 2)) -eq 1 ] && parity="奇数"
echo "   $num 是$parity"
