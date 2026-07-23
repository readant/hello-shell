#!/bin/bash
# ===========================================
# 01-trap-signals.sh - 信号捕获 trap
# ===========================================

echo "=== trap 信号捕获 ==="
echo ""

# -------- 创建临时文件 --------
TEMP_FILE=$(mktemp)
echo "创建临时文件：$TEMP_FILE"

# -------- 清理函数 --------
cleanup() {
    echo ""
    echo "正在清理..."
    rm -f "$TEMP_FILE"
    echo "临时文件已删除"
}

# -------- 设置 trap --------
# 脚本退出时执行 cleanup
trap cleanup EXIT

# 捕获 Ctrl+C
trap 'echo "捕获到 Ctrl+C！正在退出..."; exit 1' INT

# 捕获终止信号
trap 'echo "收到 TERM 信号"; exit 1' TERM

echo "脚本正在运行..."
echo "按 Ctrl+C 测试信号捕获"
echo ""

# -------- 模拟长时间运行 --------
for i in {1..10}; do
    echo "运行中... ($i/10)"
    echo "$i" >> "$TEMP_FILE"
    sleep 1
done

echo ""
echo "脚本正常完成"
echo "临时文件内容："
cat "$TEMP_FILE"

# exit 0 会触发 EXIT trap
exit 0
