#!/bin/bash
# ===========================================
# 05-functions.sh - 函数定义与调用
# ===========================================

echo "=== 函数练习 ==="
echo ""

# -------- 基础函数 --------
echo "1. 基础函数"
greet() {
    echo "你好，欢迎学习 Shell！"
}
greet
echo ""

# -------- 带参数的函数 --------
echo "2. 带参数"
say_hello() {
    local name=$1  # local 定义局部变量
    echo "你好，${name}！"
}
say_hello "张三"
say_hello "李四"
echo ""

# -------- 返回值 --------
echo "3. 函数返回值"
add() {
    local a=$1
    local b=$2
    echo $((a + b))  # 通过 echo 返回
}
result=$(add 3 5)
echo "3 + 5 = $result"
echo ""

# -------- 返回状态码 --------
echo "4. 状态码检查"
is_even() {
    local num=$1
    if [ $((num % 2)) -eq 0 ]; then
        return 0  # 成功
    else
        return 1  # 失败
    fi
}

if is_even 4; then
    echo "4 是偶数"
fi

if ! is_even 7; then
    echo "7 不是偶数"
fi
echo ""

# -------- 函数库 --------
echo "5. 函数库示例"
# math.sh
math_lib() {
    multiply() {
        echo $(( $1 * $2 ))
    }
    
    max() {
        if [ $1 -gt $2 ]; then
            echo $1
        else
            echo $2
        fi
    }
}

math_lib
echo "3 x 4 = $(multiply 3 4)"
echo "max(10, 20) = $(max 10 20)"
echo ""

# -------- 递归函数 --------
echo "6. 递归 - 阶乘"
factorial() {
    local n=$1
    if [ $n -le 1 ]; then
        echo 1
    else
        local prev=$(factorial $((n - 1)))
        echo $((n * prev))
    fi
}
echo "5! = $(factorial 5)"
echo "10! = $(factorial 10)"
