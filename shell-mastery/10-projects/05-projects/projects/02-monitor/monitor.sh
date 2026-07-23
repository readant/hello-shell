#!/bin/bash
# ===========================================
# 系统监控脚本
# ===========================================
# 功能：
#   - 监控 CPU、内存、磁盘使用率
#   - 超过阈值时告警
#   - 生成监控报告
#   - 支持日志记录
# ===========================================

set -euo pipefail

# -------- 默认阈值 --------
CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=90
LOG_FILE=""
REPORT_FILE=""
ALERT_EMAIL=""
VERBOSE=0

# -------- 颜色定义 --------
RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

# -------- 使用说明 --------
usage() {
    cat << EOF
用法: $0 [选项]

系统监控工具 - 检查 CPU、内存、磁盘使用情况

选项:
    --cpu-threshold N     CPU 告警阈值 (默认: 80%)
    --mem-threshold N     内存告警阈值 (默认: 80%)
    --disk-threshold N    磁盘告警阈值 (默认: 90%)
    -l, --log FILE        日志文件
    -r, --report FILE     报告输出文件
    -a, --alert EMAIL     告警邮箱（可选）
    -v, --verbose         详细输出
    -h, --help            显示帮助

示例:
    $0
    $0 --cpu-threshold 90 --disk-threshold 85
    $0 -r report.txt -l monitor.log
EOF
    exit 0
}

# -------- 参数解析 --------
while [[ $# -gt 0 ]]; do
    case $1 in
        --cpu-threshold)
            CPU_THRESHOLD="$2"
            shift 2
            ;;
        --mem-threshold)
            MEMORY_THRESHOLD="$2"
            shift 2
            ;;
        --disk-threshold)
            DISK_THRESHOLD="$2"
            shift 2
            ;;
        -l|--log)
            LOG_FILE="$2"
            shift 2
            ;;
        -r|--report)
            REPORT_FILE="$2"
            shift 2
            ;;
        -a|--alert)
            ALERT_EMAIL="$2"
            shift 2
            ;;
        -v|--verbose)
            VERBOSE=1
            shift
            ;;
        -h|--help)
            usage
            ;;
        *)
            echo "未知选项: $1" >&2
            usage
            ;;
    esac
done

# -------- 日志函数 --------
log() {
    local level=$1
    local msg=$2
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    
    case $level in
        OK)     color=$GREEN ;;
        WARN)   color=$YELLOW ;;
        ERROR)  color=$RED ;;
        INFO)   color=$BLUE ;;
        *)      color=$NC ;;
    esac
    
    echo -e "${color}[$timestamp] [$level] $msg${NC}"
    
    if [[ -n "$LOG_FILE" ]]; then
        echo "[$timestamp] [$level] $msg" >> "$LOG_FILE"
    fi
}

# -------- 监控 CPU --------
monitor_cpu() {
    log INFO "检查 CPU 使用率..."
    
    # 获取 CPU 使用率（跨平台）
    if command -v mpstat &> /dev/null; then
        # Linux
        cpu_usage=$(mpstat 1 1 | tail -1 | awk '{print 100 - $NF}')
    elif command -v vm_stat &> /dev/null; then
        # macOS
        cpu_usage=$(top -l 1 | grep "CPU usage" | awk '{print $3}' | tr -d '%')
    else
        # 通用方法
        cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}')
    fi
    
    cpu_usage=${cpu_usage%.*}  # 去除小数
    
    if [[ $cpu_usage -ge $CPU_THRESHOLD ]]; then
        log WARN "CPU 使用率过高: ${cpu_usage}% (阈值: ${CPU_THRESHOLD}%)"
        return 1
    else
        log OK "CPU 使用率正常: ${cpu_usage}%"
        return 0
    fi
}

# -------- 监控内存 --------
monitor_memory() {
    log INFO "检查内存使用率..."
    
    if command -v free &> /dev/null; then
        # Linux
        mem_info=$(free | grep Mem)
        mem_total=$(echo $mem_info | awk '{print $2}')
        mem_used=$(echo $mem_info | awk '{print $3}')
        mem_usage=$((mem_used * 100 / mem_total))
    else
        # macOS
        mem_usage=$(top -l 1 | grep PhysMem | awk '{print $10}' | tr -d '%')
        mem_usage=${mem_usage:-0}
    fi
    
    if [[ $mem_usage -ge $MEMORY_THRESHOLD ]]; then
        log WARN "内存使用率过高: ${mem_usage}% (阈值: ${MEMORY_THRESHOLD}%)"
        return 1
    else
        log OK "内存使用率正常: ${mem_usage}%"
        return 0
    fi
}

# -------- 监控磁盘 --------
monitor_disk() {
    log INFO "检查磁盘使用率..."
    
    local alerts=0
    
    while read -r line; do
        usage=$(echo "$line" | awk '{print $5}' | tr -d '%')
        mount=$(echo "$line" | awk '{print $6}')
        
        if [[ $usage -ge $DISK_THRESHOLD ]]; then
            log WARN "磁盘使用率过高: $mount (${usage}%, 阈值: ${DISK_THRESHOLD}%)"
            ((alerts++))
        else
            log OK "磁盘使用率正常: $mount (${usage}%)"
        fi
    done < <(df -h | grep -E '^/dev/' | grep -v tmpfs)
    
    [[ $alerts -gt 0 ]] && return 1 || return 0
}

# -------- 生成报告 --------
generate_report() {
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    local hostname=$(hostname)
    
    cat << EOF
==============================================
系统监控报告
==============================================
生成时间: $timestamp
主机名称: $hostname
==============================================

CPU 使用率阈值:  ${CPU_THRESHOLD}%
内存使用率阈值: ${MEMORY_THRESHOLD}%
磁盘使用率阈值: ${DISK_THRESHOLD}%

==============================================
详细信息
==============================================

CPU 信息:
$(mpstat 2>/dev/null || top -l 1 | head -10)

内存信息:
$(free -h 2>/dev/null || vm_stat)

磁盘信息:
$(df -h | grep -E '^/dev/')

==============================================
EOF
}

# -------- 发送告警 --------
send_alert() {
    local message=$1
    
    if [[ -n "$ALERT_EMAIL" ]]; then
        echo "$message" | mail -s "系统告警 - $(hostname)" "$ALERT_EMAIL" 2>/dev/null || true
    fi
}

# -------- 主函数 --------
main() {
    log INFO "开始系统监控检查..."
    
    local cpu_ok=1
    local mem_ok=1
    local disk_ok=1
    
    # 执行各项检查
    monitor_cpu || cpu_ok=0
    monitor_memory || mem_ok=0
    monitor_disk || disk_ok=0
    
    # 生成报告
    if [[ -n "$REPORT_FILE" ]]; then
        generate_report > "$REPORT_FILE"
        log INFO "报告已生成: $REPORT_FILE"
    fi
    
    # 发送告警
    if [[ $cpu_ok -eq 0 ]] || [[ $mem_ok -eq 0 ]] || [[ $disk_ok -eq 0 ]]; then
        send_alert "系统资源使用率超过阈值，请检查！"
    fi
    
    # 返回状态
    if [[ $cpu_ok -eq 0 ]] || [[ $mem_ok -eq 0 ]] || [[ $disk_ok -eq 0 ]]; then
        log WARN "检查完成，存在告警项"
        exit 1
    else
        log OK "检查完成，一切正常"
        exit 0
    fi
}

# -------- 执行 --------
main
