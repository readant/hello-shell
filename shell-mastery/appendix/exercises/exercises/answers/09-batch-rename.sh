#!/bin/bash
# ===========================================
# 练习9：批量重命名器（参考答案）
# ===========================================

echo "=== 批量重命名器 ==="
echo ""

# 默认配置
TARGET_DIR=""
PREFIX=""
SUFFIX=""
REPLACE_OLD=""
REPLACE_NEW=""
ADD_DATE=0
DRY_RUN=0

# 用法说明
usage() {
    cat << EOF
用法: $0 [选项] <目录>

选项:
    -p, --prefix PREFIX      添加前缀
    -s, --suffix SUFFIX      添加后缀
    -r, --replace OLD NEW    替换字符串
    -d, --date               添加日期前缀
    -n, --dry-run            仅显示，不执行
    -h, --help               显示帮助

示例:
    $0 -p "photo_" ./images
    $0 -s "_backup" -d ./data
    $0 -r ".jpg" ".png" ./photos
    $0 -n -p "test_" ./temp    # 预览模式
EOF
    exit 0
}

# 参数解析
while [[ $# -gt 0 ]]; do
    case $1 in
        -p|--prefix) PREFIX="$2"; shift 2 ;;
        -s|--suffix) SUFFIX="$2"; shift 2 ;;
        -r|--replace) REPLACE_OLD="$2"; REPLACE_NEW="$3"; shift 3 ;;
        -d|--date) ADD_DATE=1; shift ;;
        -n|--dry-run) DRY_RUN=1; shift ;;
        -h|--help) usage ;;
        -*) echo "未知选项: $1" >&2; exit 1 ;;
        *) TARGET_DIR="$1"; shift ;;
    esac
done

# 参数验证
if [[ -z "$TARGET_DIR" ]] || [[ ! -d "$TARGET_DIR" ]]; then
    echo "错误：请指定有效目录" >&2
    exit 1
fi

# 计数器
count=0

# 日期前缀
date_prefix=""
[[ $ADD_DATE -eq 1 ]] && date_prefix=$(date '+%Y%m%d_')

echo "目标目录: $(realpath "$TARGET_DIR")"
echo "操作: $([ $DRY_RUN -eq 1 ] && echo '预览（不实际修改）' || echo '执行重命名')"
echo ""

# 遍历文件
for file in "$TARGET_DIR"/*; do
    [[ -f "$file" ]] || continue

    dir=$(dirname "$file")
    old_name=$(basename "$file")
    name="${old_name%.*}"
    ext="${old_name##*.}"

    # 没有扩展名的情况
    [[ "$name" == "$old_name" ]] && ext=""

    # 构建新文件名
    new_name="${date_prefix}${PREFIX}${name}${SUFFIX}"

    # 替换字符串
    [[ -n "$REPLACE_OLD" ]] && new_name="${new_name//${REPLACE_OLD}/${REPLACE_NEW}}"

    # 加回扩展名
    [[ -n "$ext" ]] && new_name="${new_name}.${ext}"

    # 只在文件名有变化时操作
    if [[ "$old_name" != "$new_name" ]]; then
        if [[ $DRY_RUN -eq 1 ]]; then
            echo "  $old_name  ->  $new_name"
        else
            mv "$file" "${dir}/${new_name}"
            echo "  已重命名: $old_name -> $new_name"
        fi
        ((count++))
    fi
done

echo ""
echo "完成！共处理 $count 个文件。"
