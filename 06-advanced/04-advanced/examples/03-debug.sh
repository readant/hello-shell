#!/bin/bash
# ===========================================
# 03-debug.sh - 调试技巧
# ===========================================

# -------- 调试方法1：set -x --------
echo "=== 方法1：set -x 跟踪执行 ==="
set -x  # 开启跟踪
name="Shell"
age=25
result=$((age * 2))
set +x  # 关闭跟踪
echo ""
echo "结果：$name 学习者，$result 岁"
echo ""

# -------- 调试方法2：set -v --------
echo "=== 方法2：set -v 读取跟踪 ==="
set -v  # 开启读取跟踪
line1="这行会被显示"
line2="这行也会被显示"
set +v  # 关闭
echo ""
echo "结束 set -v"
echo ""

# -------- 调试方法3：set -u --------
echo "=== 方法3：set -u 未定义变量检查 ==="
set -u  # 开启
defined_var="已定义"
echo "defined_var = $defined_var"
# echo "$undefined_var"  # 这行会导致报错
set +u  # 关闭
echo ""

# -------- 调试方法4：set -e --------
echo "=== 方法4：set -e 命令失败退出 ==="
set -e  # 开启（注意：会改变脚本行为）
# ls /不存在的路径  # 这行会导致脚本退出
set +e
echo "set -e 演示完成"
echo ""

# -------- 条件调试 --------
echo "=== 条件调试 ==="
DEBUG=${DEBUG:-0}

debug() {
    if [[ $DEBUG -eq 1 ]]; then
        echo "[DEBUG] $*" >&2
    fi
}

debug "这是一条调试信息"
debug "另一个调试信息"

# 使用方式：DEBUG=1 ./03-debug.sh
echo "提示：设置 DEBUG=1 开启调试输出"
echo ""

# -------- 函数调用跟踪 --------
echo "=== 函数调用跟踪 ==="
trace() {
    echo "  → 调用: $*"
    "$@"
    echo "  ← 返回: $?"
}

trace echo "被 trace 包装的命令"
