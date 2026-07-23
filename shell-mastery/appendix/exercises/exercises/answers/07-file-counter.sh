#!/bin/bash
# ===========================================
# 练习7：文件统计器（参考答案）
# ===========================================

echo "=== 文件类型统计器 ==="
echo ""

# 统计指定目录下各类型文件的数量
count_files() {
    local dir=${1:-.}

    if [[ ! -d "$dir" ]]; then
        echo "错误：目录不存在 - $dir"
        exit 1
    fi

    echo "统计目录: $(realpath "$dir")"
    echo ""

    # 用关联数组统计
    declare -A ext_count

    while IFS= read -r -d '' file; do
        [[ -f "$file" ]] || continue
        ext="${file##*.}"
        if [[ "$ext" == "$file" ]]; then
            ext="[无扩展名]"
        fi
        ext_count[$ext]=$(( ${ext_count[$ext]:-0} + 1 ))
    done < <(find "$dir" -type f -print0 2>/dev/null)

    # 输出结果
    echo "扩展名          文件数量"
    echo "----------------------"
    for ext in $(echo "${!ext_count[@]}" | tr ' ' '\n' | sort); do
        printf "%-14s %d\n" "$ext" "${ext_count[$ext]}"
    done

    # 统计总数
    total=0
    for count in "${ext_count[@]}"; do
        ((total += count))
    done
    echo "----------------------"
    printf "%-14s %d\n" "总计" "$total"
}

count_files "${1:-.}"
