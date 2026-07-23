#!/bin/bash
# ===========================================
# 02-arrays.sh - 数组操作
# ===========================================

echo "=== 数组基础 ==="
echo ""

# -------- 定义数组 --------
echo "1. 定义数组"
fruits=("苹果" "香蕉" "橙子" "葡萄" "西瓜")
echo "水果数组：${fruits[*]}"
echo ""

# -------- 访问元素 --------
echo "2. 访问元素"
echo "第一个：${fruits[0]}"
echo "第二个：${fruits[1]}"
echo "第三个：${fruits[2]}"
echo "最后一个：${fruits[-1]}"  # 需要 Bash 4.3+
echo ""

# -------- 数组长度 --------
echo "3. 数组长度"
echo "水果种类：${#fruits[@]}"
echo ""

# -------- 遍历数组 --------
echo "4. 遍历数组"
for fruit in "${fruits[@]}"; do
    echo "  - $fruit"
done
echo ""

# -------- 添加元素 --------
echo "5. 添加元素"
fruits+=("芒果")
echo "添加后：${fruits[*]}"
echo "新长度：${#fruits[@]}"
echo ""

# -------- 删除元素 --------
echo "6. 删除元素"
unset fruits[2]
echo "删除索引2后：${fruits[*]}"
echo "新长度：${#fruits[@]}"
echo ""

# -------- 数组切片 --------
echo "7. 数组切片"
echo "索引1-3：${fruits[@]:1:3}"
echo ""

# -------- 数字数组运算 --------
echo "8. 数字数组"
numbers=(10 20 30 40 50)

# 计算总和
sum=0
for num in "${numbers[@]}"; do
    ((sum += num))
done
echo "数组：${numbers[*]}"
echo "总和：$sum"
echo "平均值：$((sum / ${#numbers[@]}))"
