# 第三阶段：实用技能

## 本阶段目标
- 掌握文件读写与重定向
- 学会使用管道组合命令
- 掌握 sed/awk/grep 三剑客
- 理解正则表达式基础

## 📖 学习内容

### 1. 文件操作

```bash
# 创建文件
touch file.txt

# 写入文件
echo "内容" > file.txt      # 覆盖写入
echo "追加" >> file.txt     # 追加写入

# 读取文件
cat file.txt                # 全部显示
head -n 10 file.txt        # 前10行
tail -n 10 file.txt        # 后10行
tail -f file.txt           # 实时监控

# 文件属性
ls -l file.txt              # 详细信息
wc -l file.txt              # 行数统计
file file.txt               # 文件类型
```

### 2. 重定向

```bash
# 输出重定向
command > file.txt          # 标准输出到文件
command >> file.txt         # 追加到文件
command 2> error.log        # 标准错误到文件
command &> all.log          # 所有输出到文件
command > /dev/null 2>&1    # 丢弃所有输出

# 输入重定向
command < input.txt         # 从文件读取输入
command << EOF              # Here Document
多行内容
EOF
```

### 3. 管道

```bash
# 管道：前一个命令的输出作为后一个的输入
ls -l | grep ".txt"         # 查找 txt 文件
cat file.txt | sort | uniq  # 排序去重
history | tail -20          # 最近20条命令
ps aux | grep nginx         # 查找进程
```

### 4. 文本处理三剑客

**grep - 文本搜索**
```bash
grep "pattern" file         # 搜索模式
grep -i "hello" file        # 忽略大小写
grep -r "text" ./           # 递归搜索目录
grep -v "exclude" file      # 反向匹配
grep -n "line" file         # 显示行号
grep -c "pattern" file      # 统计匹配数
```

**sed - 流编辑器**
```bash
sed 's/old/new/' file       # 替换（每行第一个）
sed 's/old/new/g' file      # 替换所有
sed -i 's/old/new/g' file   # 直接修改文件
sed -n '10,20p' file        # 打印10-20行
sed '/pattern/d' file       # 删除匹配行
```

**awk - 文本分析**
```bash
awk '{print $1}' file       # 打印第一列
awk -F: '{print $1}' file   # 指定分隔符
awk 'NR==5' file            # 打印第5行
awk '/pattern/ {print}' file # 打印匹配行
awk '{sum+=$1} END {print sum}' file  # 求和
```

### 5. 正则表达式

```bash
# 基础元字符
.     # 任意单个字符
*     # 前一个字符0次或多次
^     # 行首
$     # 行尾
[]    # 字符集
[^]   # 排除字符集

# 常用模式
^[A-Z]        # 以大写字母开头
[0-9]+$       # 以数字结尾
a.*b          # a开头b结尾
```

## 🎯 动手练习

1. 统计文件中每个单词出现的次数
2. 使用 sed 批量替换文件中的内容
3. 用 awk 分析日志文件中的访问 IP

## ✅ 自测清单

- [ ] 我能熟练使用重定向 `>` `>>` `<`
- [ ] 我能用管道 `|` 组合多个命令
- [ ] 我能用 grep 搜索文本内容
- [ ] 我能用 sed 进行查找替换
- [ ] 我能用 awk 处理结构化数据

## ➡️ 下一步

完成本阶段后，进入 [06-advanced](../06-advanced/) 学习信号、调试、工程化。
