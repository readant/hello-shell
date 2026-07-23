#!/bin/bash
# ===========================================
# 练习3：温度转换器
# ===========================================

echo "=== 温度转换器 ==="
echo ""

# 转换函数
celsius_to_fahrenheit() {
    local celsius=$1
    # 公式：F = C × 9/5 + 32
    echo $(( celsius * 9 / 5 + 32 ))
}

fahrenheit_to_celsius() {
    local fahrenheit=$1
    # 公式：C = (F - 32) × 5/9
    echo $(( (fahrenheit - 32) * 5 / 9 ))
}

# 选择转换方向
echo "请选择转换方向："
echo "1. 摄氏度 → 华氏度"
echo "2. 华氏度 → 摄氏度"
echo ""
read -p "请输入选择 (1/2)：" choice

case $choice in
    1)
        echo -n "请输入摄氏度："
        read celsius
        fahrenheit=$(celsius_to_fahrenheit $celsius)
        echo "${celsius}°C = ${fahrenheit}°F"
        ;;
    2)
        echo -n "请输入华氏度："
        read fahrenheit
        celsius=$(fahrenheit_to_celsius $fahrenheit)
        echo "${fahrenheit}°F = ${celsius}°C"
        ;;
    *)
        echo "无效的选择！"
        exit 1
        ;;
esac
