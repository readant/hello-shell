#!/bin/bash
# ===========================================
# 练习7：文件类型统计器
# ===========================================

echo "=== 文件类型统计器 ==="
echo ""

# -------- 统计函数 --------
count_by_extension() {
    local dir=${1:-.}
    
    echo "统计目录: $(realpath $dir)"
    echo ""
    
    # 使用关联数组统计（需要 Bash 4+）
    declare -A ext_count
    
    while IFS= read -r -d '' file; do
        if [[ -f "$file" ]]; then
            ext="${file##*.}"
            if [[ "$ext" == "$file" ]]; then
                ext="[无扩展名]"
            fi
            ext_count[$ext]=$(( ${ext_count[$ext]:-0} + 1 ))
        fi
    done < <(find "$dir" -type f -print0 2>/dev/null)
    
    # 排序输出
    echo "扩展名        文件数量"
    echo "-------------------"
    for ext in $(echo "${!ext_count[@]}" | tr ' ' '\n' | sort); do
        printf "%-12s %d\n" "$ext" "${ext_count[$ext]}"
    done
}

# -------- 使用方法 --------
if [[ -d "${1:-.}" ]]; then
    count_by_extension "$1"
else
    echo "用法: $0 [目录]"
    echo "示例: $0 /path/to/directory"
fi
