#!/bin/bash
# ===========================================
# 04-loops.sh - 循环结构
# ===========================================

echo "=== 循环练习 ==="
echo ""

# -------- for 循环（列表） --------
echo "1. for 循环 - 遍历列表"
for fruit in 苹果 香蕉 橙子 葡萄; do
    echo "   水果：$fruit"
done
echo ""

# -------- for 循环（序列） --------
echo "2. for 循环 - 数字序列"
echo "   1到5："
for i in {1..5}; do
    echo -n "   $i "
done
echo ""
echo ""

# -------- for 循环（C风格） --------
echo "3. for 循环 - C 风格"
for ((i=1; i<=5; i++)); do
    echo "   第 $i 次"
done
echo ""

# -------- while 循环 --------
echo "4. while 循环 - 计数"
count=1
while [ $count -le 5 ]; do
    echo "   计数：$count"
    ((count++))
done
echo ""

# -------- while 读取文件 --------
echo "5. while 循环 - 读取文件内容"
echo -e "第一行\n第二行\n第三行" > temp.txt
while IFS= read -r line; do
    echo "   读取：$line"
done < temp.txt
rm -f temp.txt
echo ""

# -------- until 循环 --------
echo "6. until 循环"
num=1
until [ $num -gt 5 ]; do
    echo "   until: $num"
    ((num++))
done
echo ""

# -------- break 和 continue --------
echo "7. break - 遇到5停止"
for i in {1..10}; do
    if [ $i -eq 5 ]; then
        break
    fi
    echo -n "   $i"
done
echo ""
echo ""

echo "8. continue - 跳过偶数"
for i in {1..10}; do
    if [ $((i % 2)) -eq 0 ]; then
        continue
    fi
    echo -n "   $i"
done
echo ""
echo ""

# -------- 嵌套循环 --------
echo "9. 嵌套循环 - 九九乘法表（部分）"
for ((i=1; i<=5; i++)); do
    for ((j=1; j<=i; j++)); do
        echo -n "   ${j}x${i}=$((i*j))"
    done
    echo ""
done
