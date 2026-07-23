#!/bin/bash
# ===========================================
# 练习4：数组统计
# ===========================================

echo "=== 数组统计 ==="
echo ""

# 定义数组
numbers=(85 92 78 95 88 76 91 83 79 94)

echo "数组内容：${numbers[*]}"
echo "元素个数：${#numbers[@]}"
echo ""

# -------- 找最大值 --------
max=${numbers[0]}
for num in "${numbers[@]}"; do
    if [ $num -gt $max ]; then
        max=$num
    fi
done
echo "最大值：$max"

# -------- 找最小值 --------
min=${numbers[0]}
for num in "${numbers[@]}"; do
    if [ $num -lt $min ]; then
        min=$num
    fi
done
echo "最小值：$min"

# -------- 计算总和 --------
sum=0
for num in "${numbers[@]}"; do
    ((sum += num))
done
echo "总和：$sum"

# -------- 计算平均值 --------
avg=$((sum / ${#numbers[@]}))
echo "平均值：$avg"

# -------- 统计大于平均值的个数 --------
count=0
for num in "${numbers[@]}"; do
    if [ $num -gt $avg ]; then
        ((count++))
    fi
done
echo "大于平均值的个数：$count"
