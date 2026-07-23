# 第四阶段：进阶模式

## 本阶段目标
- 学会使用 trap 捕获信号
- 掌握调试技巧
- 理解参数解析
- 学习错误处理最佳实践

## 📖 学习内容

### 1. 信号与 trap

```bash
# 常用信号
# SIGINT  (2)  - Ctrl+C
# SIGTERM (15) - 终止信号
# EXIT    (0)  - 脚本退出
# ERR           - 命令失败
# DEBUG         - 每条命令执行前

# 捕获信号
trap 'echo "捕获到 Ctrl+C，正在清理..."; cleanup' INT

# 忽略信号
trap '' INT

# 恢复默认行为
trap - INT

# 退出时清理
cleanup() {
    rm -f /tmp/tempfile_*
    echo "清理完成"
}
trap cleanup EXIT
```

### 2. 调试技巧

```bash
# 方法1：set 选项
set -x   # 执行前打印命令
set -v   # 读取时打印行
set -u   # 未定义变量报错
set -e   # 命令失败立即退出
set -o pipefail  # 管道中任意失败则失败

# 方法2：局部调试
set -x
# 需要调试的代码
set +x

# 方法3：环境变量
BASH_XTRACEFD=2  # 跟踪输出到 stderr
```

### 3. 参数解析

**基础方式**
```bash
# 访问参数
$0    # 脚本名
$1-$9 # 位置参数
$@    # 所有参数（独立引用）
$*    # 所有参数（作为字符串）
$#    # 参数个数
$?    # 上次命令退出码
$$    # 当前进程 PID
```

**getopts**
```bash
while getopts "f:o:vh" opt; do
    case $opt in
        f) INPUT_FILE="$OPTARG" ;;
        o) OUTPUT_FILE="$OPTARG" ;;
        v) VERBOSE=1 ;;
        h) usage; exit 0 ;;
        *) usage; exit 1 ;;
    esac
done
shift $((OPTIND - 1))
```

**getopt（更强大）**
```bash
OPTS=$(getopt -o f:o:vh --long file:,output:,verbose,help -n "$0" -- "$@")
eval set -- "$OPTS"
```

### 4. 错误处理

```bash
# 严格模式
set -euo pipefail
IFS=$'\n\t'

# 错误捕获
error_handler() {
    echo "错误发生在第 $1 行，退出码：$2"
}
trap 'error_handler $LINENO $?' ERR

# 安全的函数调用
safe_command() {
    local result
    if result=$(command "$@" 2>&1); then
        echo "$result"
        return 0
    else
        echo "命令失败：$result" >&2
        return 1
    fi
}
```

### 5. 日志与输出

```bash
# 日志级别
LOG_LEVEL=${LOG_LEVEL:-INFO}

log() {
    local level=$1
    local msg=$2
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] [$level] $msg" >&2
}

log INFO "开始执行"
log ERROR "发生错误"
```

## 🎯 动手练习

1. 创建一个带参数解析的脚本
2. 实现完善的错误处理和日志记录
3. 使用 trap 实现优雅退出

## ✅ 自测清单

- [ ] 我能使用 trap 捕获常见信号
- [ ] 我能用 set -x 调试脚本
- [ ] 我能用 getopts 解析命令行参数
- [ ] 我能实现完善的错误处理

## ➡️ 下一步

完成本阶段后，进入 [10-projects](../10-projects/) 进行实战项目练习。
