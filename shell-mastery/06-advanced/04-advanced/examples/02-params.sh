#!/bin/bash
# ===========================================
# 02-params.sh - 参数解析
# ===========================================

# -------- 使用说明 --------
usage() {
    cat << EOF
用法: $0 [选项] <参数>

选项:
    -f, --file FILE      输入文件
    -o, --output FILE    输出文件
    -v, --verbose        详细输出
    -h, --help           显示帮助

示例:
    $0 -f input.txt -o output.txt
    $0 --file data.csv --verbose
EOF
    exit 0
}

# -------- 默认值 --------
INPUT_FILE=""
OUTPUT_FILE=""
VERBOSE=0

# -------- 参数解析 --------
echo "=== 参数解析 ==="
echo ""

# 方法1：基础 while + case
while [[ $# -gt 0 ]]; do
    case $1 in
        -f|--file)
            INPUT_FILE="$2"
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
            echo "未知选项：$1" >&2
            usage
            ;;
        *)
            POSITIONAL_ARGS+=("$1")
            shift
            ;;
    esac
done

# -------- 输出解析结果 --------
echo "解析结果："
echo "  输入文件：${INPUT_FILE:-未指定}"
echo "  输出文件：${OUTPUT_FILE:-未指定}"
echo "  详细模式：$([ $VERBOSE -eq 1 ] && echo '开启' || echo '关闭')"
echo "  其他参数：${POSITIONAL_ARGS[*]:-无}"
echo ""

# -------- 验证参数 --------
if [[ -z "$INPUT_FILE" ]]; then
    echo "错误：必须指定输入文件 (-f)" >&2
    exit 1
fi

if [[ ! -f "$INPUT_FILE" ]]; then
    echo "错误：输入文件不存在：$INPUT_FILE" >&2
    exit 1
fi

# -------- 执行任务 --------
echo "开始处理..."
if [[ $VERBOSE -eq 1 ]]; then
    echo "详细日志：读取 $INPUT_FILE"
fi

# 这里可以添加实际处理逻辑
echo "处理完成！"
