#!/bin/bash
# ===========================================
# 练习8：日志提取器
# ===========================================

echo "=== 日志提取器 ==="
echo ""

# -------- 配置 --------
LOG_FILE=""
START_TIME=""
END_TIME=""
KEYWORD=""
OUTPUT_FILE=""

# -------- 使用说明 --------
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

# -------- 参数解析 --------
while [[ $# -gt 0 ]]; do
    case $1 in
        -s|--start) START_TIME="$2"; shift 2 ;;
        -e|--end) END_TIME="$2"; shift 2 ;;
        -k|--keyword) KEYWORD="$2"; shift 2 ;;
        -o|--output) OUTPUT_FILE="$2"; shift 2 ;;
        -h|--help) usage ;;
        -*) echo "未知选项: $1" >&2; usage ;;
        *) LOG_FILE="$1"; shift ;;
    esac
done

# -------- 验证参数 --------
if [[ -z "$LOG_FILE" ]]; then
    echo "错误：必须指定日志文件" >&2
    usage
fi

# -------- 提取日志 --------
extract_logs() {
    local cmd="cat '$LOG_FILE'"
    
    # 时间范围过滤
    if [[ -n "$START_TIME" ]] && [[ -n "$END_TIME" ]]; then
        cmd="$cmd | awk -F'[: ]' '\$4 >= \"$START_TIME\" && \$4 <= \"$END_TIME\"'"
    elif [[ -n "$START_TIME" ]]; then
        cmd="$cmd | awk -F'[: ]' '\$4 >= \"$START_TIME\"'"
    elif [[ -n "$END_TIME" ]]; then
        cmd="$cmd | awk -F'[: ]' '\$4 <= \"$END_TIME\"'"
    fi
    
    # 关键词过滤
    if [[ -n "$KEYWORD" ]]; then
        cmd="$cmd | grep -i '$KEYWORD'"
    fi
    
    eval "$cmd"
}

# -------- 执行提取 --------
result=$(extract_logs)
line_count=$(echo "$result" | wc -l)

echo "提取结果：共 $line_count 条记录"
echo ""

if [[ -n "$OUTPUT_FILE" ]]; then
    echo "$result" > "$OUTPUT_FILE"
    echo "已保存到: $OUTPUT_FILE"
else
    echo "$result" | head -20
    if [[ $line_count -gt 20 ]]; then
        echo "... 还有 $((line_count - 20)) 条记录"
    fi
fi
