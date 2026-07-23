#!/bin/bash
# ===========================================
# 自动备份工具
# ===========================================
# 功能：
#   - 备份指定目录
#   - 支持压缩
#   - 生成带时间戳的备份文件
#   - 保留最近 N 个备份
# ===========================================

set -euo pipefail

# -------- 默认配置 --------
BACKUP_DIR=""
DEST_DIR="./backups"
KEEP_COUNT=5
COMPRESS=0
VERBOSE=0
LOG_FILE=""

# -------- 颜色定义 --------
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# -------- 使用说明 --------
usage() {
    cat << EOF
用法: $0 [选项] <源目录>

自动备份工具 - 将源目录备份到目标位置

选项:
    -d, --dest DIR       目标目录 (默认: ./backups)
    -k, --keep N         保留最近 N 个备份 (默认: 5)
    -c, --compress       压缩备份文件
    -v, --verbose        详细输出
    -l, --log FILE       日志文件
    -h, --help           显示帮助

示例:
    $0 /home/user/documents
    $0 -d /backup -c -k 10 /var/www
EOF
    exit 0
}

# -------- 日志函数 --------
log() {
    local level=$1
    local msg=$2
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    
    case $level in
        INFO)  color=$GREEN ;;
        WARN)  color=$YELLOW ;;
        ERROR) color=$RED ;;
        *)     color=$NC ;;
    esac
    
    echo -e "${color}[$timestamp] [$level] $msg${NC}"
    
    if [[ -n "$LOG_FILE" ]]; then
        echo "[$timestamp] [$level] $msg" >> "$LOG_FILE"
    fi
}

# -------- 参数解析 --------
while [[ $# -gt 0 ]]; do
    case $1 in
        -d|--dest)
            DEST_DIR="$2"
            shift 2
            ;;
        -k|--keep)
            KEEP_COUNT="$2"
            shift 2
            ;;
        -c|--compress)
            COMPRESS=1
            shift
            ;;
        -v|--verbose)
            VERBOSE=1
            shift
            ;;
        -l|--log)
            LOG_FILE="$2"
            shift 2
            ;;
        -h|--help)
            usage
            ;;
        -*)
            log ERROR "未知选项: $1"
            usage
            ;;
        *)
            BACKUP_DIR="$1"
            shift
            ;;
    esac
done

# -------- 参数验证 --------
if [[ -z "$BACKUP_DIR" ]]; then
    log ERROR "必须指定源目录"
    usage
fi

if [[ ! -d "$BACKUP_DIR" ]]; then
    log ERROR "源目录不存在: $BACKUP_DIR"
    exit 1
fi

# -------- 执行备份 --------
perform_backup() {
    local source="$BACKUP_DIR"
    local source_name=$(basename "$source")
    local timestamp=$(date '+%Y%m%d_%H%M%S')
    local backup_name="${source_name}_${timestamp}"
    
    if [[ $COMPRESS -eq 1 ]]; then
        local archive="${DEST_DIR}/${backup_name}.tar.gz"
        log INFO "创建压缩备份: $archive"
        
        if [[ $VERBOSE -eq 1 ]]; then
            tar -czf "$archive" -C "$(dirname "$source")" "$source_name"
        else
            tar -czf "$archive" -C "$(dirname "$source")" "$source_name" 2>/dev/null
        fi
    else
        local target="${DEST_DIR}/${backup_name}"
        log INFO "创建备份: $target"
        
        if [[ $VERBOSE -eq 1 ]]; then
            cp -r "$source" "$target"
        else
            cp -r "$source" "$target" 2>/dev/null
        fi
    fi
    
    log INFO "备份完成！"
}

# -------- 清理旧备份 --------
cleanup_old() {
    log INFO "清理旧备份，保留最近 $KEEP_COUNT 个"
    
    local pattern
    if [[ $COMPRESS -eq 1 ]]; then
        pattern="*.tar.gz"
    else
        pattern="*"
    fi
    
    # 按时间排序，删除旧的
    ls -1t ${DEST_DIR}/${pattern} 2>/dev/null | tail -n +$((KEEP_COUNT + 1)) | while read -r file; do
        if [[ -n "$file" ]]; then
            log INFO "删除旧备份: $file"
            rm -rf "$file"
        fi
    done
}

# -------- 主函数 --------
main() {
    log INFO "开始备份: $BACKUP_DIR"
    
    # 创建目标目录
    mkdir -p "$DEST_DIR"
    
    # 执行备份
    perform_backup
    
    # 清理旧备份
    cleanup_old
    
    log INFO "所有操作完成！"
}

# -------- 陷阱处理 --------
cleanup() {
    local exit_code=$?
    if [[ $exit_code -ne 0 ]]; then
        log ERROR "备份过程中发生错误"
    fi
}

trap cleanup EXIT

# -------- 执行 --------
main
