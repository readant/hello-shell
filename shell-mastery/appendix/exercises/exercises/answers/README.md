# 练习题参考答案

> 仅供参考，建议先独立完成练习。

## 练习1：自我介绍脚本

```bash
#!/bin/bash
echo "=== 自我介绍 ==="
echo -n "请输入你的名字："
read name
echo -n "请输入你的年龄："
read age
echo "你好！我是$name，今年${age}岁"
```

---

## 练习2：简单计算器

```bash
#!/bin/bash
echo -n "请输入第一个数字："
read num1
echo -n "请输入运算符 (+ - * /)："
read op
echo -n "请输入第二个数字："
read num2

case $op in
    +) echo "$num1 + $num2 = $((num1 + num2))" ;;
    -) echo "$num1 - $num2 = $((num1 - num2))" ;;
    \*) echo "$num1 * $num2 = $((num1 * num2))" ;;
    /)
        if [ $num2 -eq 0 ]; then
            echo "错误：除数不能为0"
        else
            echo "$num1 / $num2 = $((num1 / num2))"
        fi
        ;;
    *) echo "不支持的运算符" ;;
esac
```

---

## 练习3：温度转换器

```bash
#!/bin/bash
c_to_f() { echo $(( $1 * 9 / 5 + 32 )); }
f_to_c() { echo $(( ($1 - 32) * 5 / 9 )); }

echo "1. 摄氏度 -> 华氏度"
echo "2. 华氏度 -> 摄氏度"
read -p "选择 (1/2): " choice

case $choice in
    1) read -p "摄氏度: " c; echo "${c}°C = $(c_to_f $c)°F" ;;
    2) read -p "华氏度: " f; echo "${f}°F = $(f_to_c $f)°C" ;;
esac
```

---

## 练习4：数组统计

```bash
#!/bin/bash
arr=(85 92 78 95 88 76 91)

# 最大值
max=${arr[0]}
for n in "${arr[@]}"; do
    [ $n -gt $max ] && max=$n
done

# 最小值
min=${arr[0]}
for n in "${arr[@]}"; do
    [ $n -lt $min ] && min=$n
done

# 总和与平均
sum=0
for n in "${arr[@]}"; do ((sum += n)); done
avg=$((sum / ${#arr[@]}))

echo "最大值: $max"
echo "最小值: $min"
echo "平均值: $avg"
```

---

## 练习5：密码验证器

```bash
#!/bin/bash
echo -n "请输入密码: "
read -s pwd

errors=0
[ ${#pwd} -lt 8 ] && echo "❌ 长度不足8位" && ((errors++))
echo "$pwd" | grep -q '[A-Z]' || { echo "❌ 缺少大写字母"; ((errors++)); }
echo "$pwd" | grep -q '[a-z]' || { echo "❌ 缺少小写字母"; ((errors++)); }
echo "$pwd" | grep -q '[0-9]' || { echo "❌ 缺少数字"; ((errors++)); }

[ $errors -eq 0 ] && echo "✅ 密码验证通过"
```

---

## 练习6：成绩等级转换

```bash
#!/bin/bash
get_grade() {
    case $(( ($1 + 9) / 10 )) in
        10|9) echo "A" ;;
        8) echo "B" ;;
        7) echo "C" ;;
        6) echo "D" ;;
        *) echo "F" ;;
    esac
}

for score in 95 82 78 65 45; do
    echo "$score -> $(get_grade $score)"
done
```

---

## 💡 提示

这些答案只是参考实现，还有很多其他解法。尝试用不同的方式实现相同的功能，可以加深理解。
