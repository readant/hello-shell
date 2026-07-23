#!/bin/bash
# ===========================================
# 练习6：成绩等级转换
# ===========================================

echo "=== 成绩等级转换 ==="
echo ""

# -------- 转换函数 --------
get_grade() {
    local score=$1
    local grade
    
    if [ $score -ge 90 ]; then
        grade="A (优秀)"
    elif [ $score -ge 80 ]; then
        grade="B (良好)"
    elif [ $score -ge 70 ]; then
        grade="C (中等)"
    elif [ $score -ge 60 ]; then
        grade="D (及格)"
    else
        grade="F (不及格)"
    fi
    
    echo $grade
}

# -------- 测试数据 --------
scores=(95 82 78 65 45 88 73 91 56 80)

echo "成绩列表："
echo "-------------------"
printf "%-8s %-15s\n" "分数" "等级"
echo "-------------------"

for score in "${scores[@]}"; do
    grade=$(get_grade $score)
    printf "%-8d %-15s\n" "$score" "$grade"
done

echo "-------------------"
echo ""

# -------- 统计 --------
echo "统计信息："
total=0
for score in "${scores[@]}"; do
    ((total += score))
done
avg=$((total / ${#scores[@]}))
echo "平均分：$avg"
echo "最高分：$(printf '%s\n' "${scores[@]}" | sort -n | tail -1)"
echo "最低分：$(printf '%s\n' "${scores[@]}" | sort -n | head -1)"
