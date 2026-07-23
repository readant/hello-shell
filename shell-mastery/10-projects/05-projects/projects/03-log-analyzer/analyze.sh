#!/bin/bash
# ===========================================
# 日志分析器
# ===========================================
# 功能：
#   - 解析 Apache/Nginx 访问日志
#   - 统计 IP 访问次数
#   - 分析热门页面
#   - 生成 HTML 报告
# ===========================================

set -euo pipefail

# -------- 默认配置 --------
LOG_FILE=""
TOP_N=10
OUTPUT_FILE=""
VERBOSE=0

# -------- 颜色定义 --------
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# -------- 使用说明 --------
usage() {
    cat << EOF
用法: $0 [选项] <日志文件>

日志分析工具 - 分析 Web 服务器访问日志

选项:
    -n, --top N           显示前 N 个结果 (默认: 10)
    -o, --output FILE     输出 HTML 报告
    -v, --verbose         详细输出
    -h, --help            显示帮助

示例:
    $0 access.log
    $0 -n 20 -o report.html access.log
EOF
    exit 0
}

# -------- 参数解析 --------
while [[ $# -gt 0 ]]; do
    case $1 in
        -n|--top)
            TOP_N="$2"
            shift 2
            ;;
        -o|--output)
            OUTPUT_FILE="$2"
            shift 2
            ;;
        -v|--verbose)
            VERBOSE=1
            shift
            ;;
        -h|--help)
            usage
            ;;
        -*)
            echo "未知选项: $1" >&2
            usage
            ;;
        *)
            LOG_FILE="$1"
            shift
            ;;
    esac
done

# -------- 参数验证 --------
if [[ -z "$LOG_FILE" ]]; then
    echo "错误：必须指定日志文件" >&2
    usage
fi

if [[ ! -f "$LOG_FILE" ]]; then
    echo "错误：日志文件不存在: $LOG_FILE" >&2
    exit 1
fi

# -------- 分析函数 --------
analyze_ips() {
    echo -e "${BLUE}=== IP 访问统计 (Top $TOP_N) ===${NC}"
    awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -rn | head -n "$TOP_N"
    echo ""
}

analyze_pages() {
    echo -e "${BLUE}=== 热门页面 (Top $TOP_N) ===${NC}"
    awk '{print $7}' "$LOG_FILE" | sort | uniq -c | sort -rn | head -n "$TOP_N"
    echo ""
}

analyze_status() {
    echo -e "${BLUE}=== HTTP 状态码统计 ===${NC}"
    awk '{print $9}' "$LOG_FILE" | sort | uniq -c | sort -rn
    echo ""
}

analyze_hourly() {
    echo -e "${BLUE}=== 每小时访问量 ===${NC}"
    awk '{print substr($4,14,2)}' "$LOG_FILE" | sort | uniq -c | sort -k2
    echo ""
}

# -------- 生成 HTML 报告 --------
generate_html() {
    local output=$1
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    
    cat > "$output" << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>日志分析报告</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        h1 { color: #333; }
        h2 { color: #666; border-bottom: 1px solid #ddd; padding-bottom: 5px; }
        table { border-collapse: collapse; width: 100%; margin-bottom: 20px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f2f2f2; }
        tr:nth-child(even) { background-color: #f9f9f9; }
        .summary { background: #e7f3fe; padding: 15px; border-radius: 5px; }
    </style>
</head>
<body>
    <h1>日志分析报告</h1>
    <div class="summary">
        <p><strong>生成时间：</strong> TIMESTAMP_PLACEHOLDER</p>
        <p><strong>日志文件：</strong> LOGFILE_PLACEHOLDER</p>
    </div>
EOF
    
    # 替换占位符
    sed -i "s/TIMESTAMP_PLACEHOLDER/$timestamp/" "$output"
    sed -i "s|LOGFILE_PLACEHOLDER|$LOG_FILE|" "$output"
    
    # 添加 IP 统计
    echo "    <h2>IP 访问统计 (Top $TOP_N)</h2>" >> "$output"
    echo "    <table>" >> "$output"
    echo "        <tr><th>访问次数</th><th>IP 地址</th></tr>" >> "$output"
    awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -rn | head -n "$TOP_N" | \
        awk '{print "        <tr><td>" $1 "</td><td>" $2 "</td></tr>"}' >> "$output"
    echo "    </table>" >> "$output"
    
    # 添加页面统计
    echo "    <h2>热门页面 (Top $TOP_N)</h2>" >> "$output"
    echo "    <table>" >> "$output"
    echo "        <tr><th>访问次数</th><th>页面</th></tr>" >> "$output"
    awk '{print $7}' "$LOG_FILE" | sort | uniq -c | sort -rn | head -n "$TOP_N" | \
        awk '{print "        <tr><td>" $1 "</td><td>" $2 "</td></tr>"}' >> "$output"
    echo "    </table>" >> "$output"
    
    cat >> "$output" << 'EOF'
</body>
</html>
EOF
    
    echo -e "${GREEN}报告已生成: $output${NC}"
}

# -------- 主函数 --------
main() {
    echo -e "${BLUE}========================================${NC}"
    echo -e "${BLUE}       日志分析器${NC}"
    echo -e "${BLUE}========================================${NC}"
    echo ""
    
    analyze_ips
    analyze_pages
    analyze_status
    analyze_hourly
    
    if [[ -n "$OUTPUT_FILE" ]]; then
        generate_html "$OUTPUT_FILE"
    fi
    
    echo -e "${GREEN}分析完成！${NC}"
}

# -------- 执行 --------
main
