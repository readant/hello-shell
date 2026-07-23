#!/bin/bash
# ===========================================
# 练习8：日志提取器（参考答案）
# ===========================================

echo "=== 日志提取器 ==="
echo ""

# 默认配置
LOG_FILE=""
START_TIME=""
END_TIME=""
KEYWORD=""
OUTPUT_FILE=""

# 用法说明
usage() {
    cat << EOF
用法: $0 [选项] <日志文件>

选项:
    -s, --start TIME    开始时间 (格式: HH:MM)
    -e, --end TIME      结束时间 (格式: HH:MM)
    -k, --keyword KEY   关键词过滤
    -o, --output FILE   输出文件

示例:
    $0 -s "10:00" -e "12:00" access.log
    $0 -k "ERROR" -o errors.txt app.log
EOF
    exit 0
}

# 参数解析
while [[ $# -gt 0 ]]; do
    case $1 in
        -s|--start) START_TIME="$2"; shift 2 ;;
        -e|--end) END_TIME="$2"; shift 2 ;;
        -k|--keyword) KEYWORD="$2"; shift 2 ;;
        -o|--output) OUTPUT_FILE="$2"; shift 2 ;;
        -h|--help) usage ;;
        -*) echo "未知选项: $1" >&2; exit 1 ;;
        *) LOG_FILE="$1"; shift ;;
    esac
done

# 参数验证
if [[ -z "$LOG_FILE" ]]; then
    echo "错误：请指定日志文件" >&2
    exit 1
fi

if [[ ! -f "$LOG_FILE" ]]; then
    echo "错误：文件不存在 - $LOG_FILE" >&2
    exit 1
fi

# 构建过滤管道
result=$(cat "$LOG_FILE")

# 时间过滤
if [[ -n "$START_TIME" ]]; then
    result=$(echo "$result" | awk -F'[: ]' -v t="$START_TIME" '$4 >= t')
fi
if [[ -n "$END_TIME" ]]; then
    result=$(echo "$result" | awk -F'[: ]' -v t="$END_TIME" '$4 <= t')
fi

# 关键词过滤
if [[ -n "$KEYWORD" ]]; then
    result=$(echo "$result" | grep -i "$KEYWORD")
fi

# 统计行数
line_count=$(echo "$result" | grep -c .)

echo "提取结果：共 $line_count 条记录"
echo ""

# 输出或保存
if [[ -n "$OUTPUT_FILE" ]]; then
    echo "$result" > "$OUTPUT_FILE"
    echo "已保存到: $OUTPUT_FILE"
elif [[ $line_count -gt 20 ]]; then
    echo "$result" | head -20
    echo "... 还有 $((line_count - 20)) 条记录"
    echo ""
    echo "提示：使用 -o 参数保存完整结果"
else
    echo "$result"
fi
