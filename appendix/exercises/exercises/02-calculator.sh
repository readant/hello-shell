#!/bin/bash
# ===========================================
# 练习2：简单计算器
# ===========================================

echo "=== 简单计算器 ==="
echo ""

# 获取输入
echo -n "请输入第一个数字："
read num1

echo -n "请输入运算符 (+ - * /)："
read operator

echo -n "请输入第二个数字："
read num2

echo ""

# 执行计算
case $operator in
    +)
        result=$((num1 + num2))
        echo "$num1 + $num2 = $result"
        ;;
    -)
        result=$((num1 - num2))
        echo "$num1 - $num2 = $result"
        ;;
    \*)
        result=$((num1 * num2))
        echo "$num1 × $num2 = $result"
        ;;
    /)
        if [ $num2 -eq 0 ]; then
            echo "错误：除数不能为0！"
            exit 1
        fi
        result=$((num1 / num2))
        remainder=$((num1 % num2))
        echo "$num1 ÷ $num2 = $result (余 $remainder)"
        ;;
    *)
        echo "错误：不支持的运算符 '$operator'"
        echo "支持的运算符：+ - * /"
        exit 1
        ;;
esac
