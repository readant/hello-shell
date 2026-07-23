#!/bin/bash
# ===========================================
# 练习9：批量重命名器
# ===========================================

echo "=== 批量重命名器 ==="
echo ""

# -------- 使用说明 --------
usage() {
    cat << EOF
用法: $0 [选项] <目录>

选项:
    -p, --prefix PREFIX    添加前缀
    -s, --suffix SUFFIX    添加后缀
    -r, --replace OLD NEW  替换字符串
    -d, --date             添加日期前缀
    -n, --dry-run          仅显示，不执行
    -h, --help             显示帮助

示例:
    $0 -p "photo_" ./images
    $0 -s "_backup" -d ./data
    $0 -r ".jpg" ".png" ./photos
EOF
    exit 0
}

# -------- 默认值 --------
TARGET_DIR=""
PREFIX=""
SUFFIX=""
REPLACE_OLD=""
REPLACE_NEW=""
ADD_DATE=0
DRY_RUN=0

# -------- 参数解析 --------
while [[ $# -gt 0 ]]; do
    case $1 in
        -p|--prefix) PREFIX="$2"; shift 2 ;;
        -s|--suffix) SUFFIX="$2"; shift 2 ;;
        -r|--replace) REPLACE_OLD="$2"; REPLACE_NEW="$3"; shift 3 ;;
        -d|--date) ADD_DATE=1; shift ;;
        -n|--dry-run) DRY_RUN=1; shift ;;
        -h|--help) usage ;;
        -*) echo "未知选项: $1" >&2; usage ;;
        *) TARGET_DIR="$1"; shift ;;
    esac
done

# -------- 验证参数 --------
if [[ -z "$TARGET_DIR" ]] || [[ ! -d "$TARGET_DIR" ]]; then
    echo "错误：请指定有效目录" >&2
    usage
fi

# -------- 重命名函数 --------
rename_files() {
    local date_prefix=""
    if [[ $ADD_DATE -eq 1 ]]; then
        date_prefix=$(date '+%Y%m%d_')
    fi
    
    echo "目标目录: $TARGET_DIR"
    echo "操作模式: $([ $DRY_RUN -eq 1 ] && echo '预览' || echo '执行')"
    echo ""
    
    for file in "$TARGET_DIR"/*; do
        [[ -f "$file" ]] || continue
        
        local dirname=$(dirname "$file")
        local basename=$(basename "$file")
        local name="${basename%.*}"
        local ext="${basename##*.}"
        
        # 如果没有扩展名
        if [[ "$name" == "$basename" ]]; then
            ext=""
        fi
        
        # 构建新文件名
        local new_name="${date_prefix}${PREFIX}${name}${SUFFIX}"
        
        # 替换字符串
        if [[ -n "$REPLACE_OLD" ]]; then
            new_name="${new_name//${REPLACE_OLD}/${REPLACE_NEW}}"
        fi
        
        # 添加扩展名
        if [[ -n "$ext" ]]; then
            new_name="${new_name}.${ext}"
        fi
        
        local new_path="${dirname}/${new_name}"
        
        if [[ "$file" != "$new_path" ]]; then
            if [[ $DRY_RUN -eq 1 ]]; then
                echo "重命名: $basename -> $new_name"
            else
                mv "$file" "$new_path"
                echo "已重命名: $basename -> $new_name"
            fi
        fi
    done
}

# -------- 执行 --------
rename_files

echo ""
echo "完成！"
