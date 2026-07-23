# Shell 脚本速查表

> 快速查阅常用 Shell 命令和语法。

## 📋 基础语法

### 变量
```bash
name="value"           # 赋值（等号两边不能有空格）
echo $name             # 使用变量
echo ${name}           # 明确变量边界
readonly PI=3.14       # 只读变量
unset name             # 删除变量
```

### 字符串
```bash
str="Hello"
echo ${#str}           # 长度: 5
echo ${str:0:3}        # 截取: Hel
echo ${str/Hello/Hi}   # 替换: Hi
echo ${str,,}          # 转小写
echo ${str^^}          # 转大写
```

### 数组
```bash
arr=(a b c)            # 定义
echo ${arr[0]}         # 第一个元素
echo ${arr[@]}         # 所有元素
echo ${#arr[@]}        # 长度
arr+=(d)               # 追加
```

---

## 🔀 流程控制

### 条件判断
```bash
# if 语句
if [ condition ]; then
    # ...
elif [ condition ]; then
    # ...
else
    # ...
fi

# 常用测试
[ -f file ]    # 文件存在
[ -d dir ]     # 目录存在
[ -r file ]    # 可读
[ -w file ]    # 可写
[ -x file ]    # 可执行
[ -z "$str" ]  # 字符串为空
[ "$a" = "$b" ]  # 字符串相等
[ $a -eq $b ]   # 数字相等
[ $a -gt $b ]   # 数字大于
```

### 循环
```bash
# for 循环
for i in 1 2 3; do
    echo $i
done

# 范围循环
for i in {1..10}; do
    echo $i
done

# C 风格
for ((i=0; i<10; i++)); do
    echo $i
done

# while 循环
while [ condition ]; do
    # ...
done

# until 循环
until [ condition ]; do
    # ...
done
```

### 函数
```bash
# 定义
function_name() {
    local var=$1    # 局部变量
    echo "Hello $var"
    return 0        # 返回状态码
}

# 调用
result=$(function_name "World")
```

---

## 📁 文件操作

### 基础命令
```bash
touch file           # 创建文件
mkdir dir            # 创建目录
cp src dest          # 复制
mv src dest          # 移动/重命名
rm file              # 删除
rm -rf dir           # 递归删除目录
```

### 读写文件
```bash
# 输出重定向
echo "text" > file     # 覆盖
echo "text" >> file    # 追加
command > file 2>&1    # 所有输出

# 输入重定向
command < file

# 读取文件
cat file
head -n 10 file
tail -n 10 file
tail -f file          # 实时监控
```

### 文件权限
```bash
chmod +x script.sh     # 添加执行权限
chmod 755 script.sh    # 设置权限
chown user:group file  # 修改所有者
```

---

## 🔧 常用命令

### 文本处理
```bash
# grep - 搜索
grep "pattern" file
grep -r "text" dir/
grep -i "hello" file    # 忽略大小写

# sed - 替换
sed 's/old/new/' file
sed -i 's/old/new/g' file  # 直接修改

# awk - 分析
awk '{print $1}' file
awk -F: '{print $1}' file
```

### 系统信息
```bash
date                   # 当前时间
whoami                 # 当前用户
pwd                    # 当前目录
uname -a               # 系统信息
df -h                  # 磁盘使用
free -h                # 内存使用
ps aux                 # 进程列表
top                    # 实时进程
```

### 网络
```bash
ping host              # 测试连通
curl url               # 下载
wget url               # 下载
netstat -tulpn         # 网络状态
ssh user@host          # 远程登录
scp file user@host:/   # 远程复制
```

---

## 🚀 调试技巧

```bash
set -x                 # 执行前打印命令
set -v                 # 读取时打印行
set -u                 # 未定义变量报错
set -e                 # 命令失败立即退出
set -o pipefail        # 管道失败检查

# 局部调试
set -x
# 需要调试的代码
set +x
```

---

## 📊 退出状态

```bash
$?                     # 上次命令退出码
# 0   = 成功
# 1-125 = 失败
# 126 = 命令不可执行
# 127 = 命令未找到
# 128+ = 被信号终止

# 检查退出码
if command; then
    echo "成功"
else
    echo "失败"
fi
```

---

## 💡 实用技巧

### 常用变量
```bash
$0      # 脚本名
$1-$9   # 位置参数
$@      # 所有参数
$#      # 参数个数
$$      # 当前 PID
$!      # 最后一个后台进程 PID
```

### 字符串操作
```bash
${var:-default}    # 未定义则使用默认值
${var:=default}    # 未定义则赋默认值
${var:+value}      # 已定义则使用 value
${var:?error}      # 未定义则报错
```

### 日期格式
```bash
date '+%Y-%m-%d'           # 2024-01-01
date '+%Y-%m-%d %H:%M:%S' # 2024-01-01 12:00:00
date '+%s'                 # Unix 时间戳
date -d '2 days ago'       # 两天前（GNU date）
```

---

## 🔗 参考链接

- [Bash Guide](https://guide.bash.academy/)
- [ShellCheck](https://www.shellcheck.net/)
- [GNU Bash Manual](https://www.gnu.org/software/bash/manual/)
