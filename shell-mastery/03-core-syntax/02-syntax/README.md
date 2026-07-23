# 第二阶段：核心语法

## 本阶段目标
- 掌握变量、字符串、数组的使用
- 学会条件判断 if/else
- 掌握 for/while 循环
- 理解函数定义与调用

## 📖 学习内容

### 1. 变量与数据类型

**变量命名规则：**
- 只能包含字母、数字、下划线
- 不能以数字开头
- 区分大小写

```bash
# 字符串变量
name="张三"

# 数字变量
age=25

# 只读变量
readonly PI=3.14

# 环境变量
export PATH="$PATH:/usr/local/bin"
```

**变量引用：**
```bash
name="Shell"
echo "$name"      # 推荐：清晰明确
echo "${name}s"   # 需要大括号的情况：拼接
echo '$name'      # 单引号：原样输出，不解析
```

### 2. 字符串操作

```bash
str="Hello, World!"

echo ${#str}          # 长度：13
echo ${str:0:5}       # 截取：Hello
echo ${str/World/Bash} # 替换：Hello, Bash!
echo ${str,,}         # 转小写：hello, world!
echo ${str^^}         # 转大写：HELLO, WORLD!
```

### 3. 数组

```bash
# 定义数组
fruits=("苹果" "香蕉" "橙子")

# 访问元素
echo ${fruits[0]}     # 苹果
echo ${fruits[1]}     # 香蕉

# 遍历数组
for fruit in "${fruits[@]}"; do
    echo "水果：$fruit"
done

# 数组长度
echo "共有 ${#fruits[@]} 种水果"

# 添加元素
fruits+=("葡萄")
```

### 4. 条件判断

```bash
# 文件测试
[ -f file.txt ]    # 文件存在
[ -d directory ]   # 目录存在
[ -r file ]        # 可读
[ -w file ]        # 可写
[ -x file ]        # 可执行

# 字符串比较
[ "$str1" = "$str2" ]    # 相等
[ -z "$str" ]            # 为空
[ -n "$str" ]            # 不为空

# 数字比较
[ $a -eq $b ]   # 等于
[ $a -ne $b ]   # 不等于
[ $a -gt $b ]   # 大于
[ $a -lt $b ]   # 小于

# if-elif-else
if [ "$age" -ge 18 ]; then
    echo "成年人"
elif [ "$age" -ge 12 ]; then
    echo "青少年"
else
    echo "儿童"
fi
```

### 5. 循环

```bash
# for 循环
for i in 1 2 3 4 5; do
    echo "数字：$i"
done

# C 风格 for
for ((i=1; i<=10; i++)); do
    echo $i
done

# 范围循环
for i in {1..10}; do
    echo $i
done

# while 循环
count=1
while [ $count -le 5 ]; do
    echo "计数：$count"
    ((count++))
done

# until 循环（条件为假时执行）
until [ $count -eq 0 ]; do
    ((count--))
done
```

### 6. 函数

```bash
# 定义函数
greet() {
    local name=$1  # 局部变量
    echo "你好，$name！"
}

# 调用函数
greet "张三"
greet "李四"

# 返回值
add() {
    echo $(( $1 + $2 ))
}
result=$(add 3 5)
echo "3 + 5 = $result"
```

## 🎯 动手练习

1. 创建数组操作脚本，遍历并统计元素
2. 写一个数字猜猜猜游戏
3. 实现一个简单的计算器函数

## ✅ 自测清单

- [ ] 我能正确使用单引号和双引号
- [ ] 我能操作字符串（截取、替换、长度）
- [ ] 我能定义和遍历数组
- [ ] 我能写出完整的 if-elif-else 语句
- [ ] 我能使用 for 和 while 循环
- [ ] 我能定义和调用带参数的函数

## ➡️ 下一步

完成本阶段后，进入 [05-practical-skills](../05-practical-skills/) 学习文件操作、管道、文本处理。
