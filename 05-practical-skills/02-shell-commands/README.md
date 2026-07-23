# 第二阶段：常用命令

## 本阶段目标
- 掌握文件操作命令
- 学会查看文件内容
- 掌握搜索查找命令
- 了解系统信息命令

---

## 文件操作命令

### ls - 列出目录内容

```bash
ls              # 列出当前目录
ls -l           # 长格式（详细信息）
ls -a           # 显示隐藏文件
ls -la          # 组合：长格式 + 隐藏文件
ls -lh          # 人类可读的文件大小
ls -lt          # 按修改时间排序
ls -lS          # 按大小排序
ls -R           # 递归列出子目录
```

### cd - 切换目录

```bash
cd /path        # 切换到指定目录
cd              # 回到主目录
cd ~            # 回到主目录
cd ..           # 上级目录
cd -            # 上一个目录
cd ~/Documents  # 进入主目录下的 Documents
```

### cp - 复制

```bash
cp file1 file2          # 复制文件
cp file1 /path/         # 复制到指定目录
cp -r dir1 dir2         # 递归复制目录
cp -i file1 file2       # 覆盖前确认
cp -v file1 file2       # 显示复制过程
```

### mv - 移动/重命名

```bash
mv file1 /path/         # 移动文件
mv file1 file2          # 重命名文件
mv -i file1 file2       # 覆盖前确认
mv dir1 /path/          # 移动目录
```

### rm - 删除

```bash
rm file                 # 删除文件
rm -i file              # 删除前确认
rm -f file              # 强制删除
rm -r dir               # 递归删除目录
rm -rf dir              # 强制递归删除（慎用！）
```

### mkdir - 创建目录

```bash
mkdir dir               # 创建目录
mkdir -p a/b/c          # 递归创建多级目录
mkdir -m 755 dir        # 创建并设置权限
```

### touch - 创建文件

```bash
touch file              # 创建空文件
touch file1 file2       # 创建多个文件
touch -t 202401011200 file  # 修改时间戳
```

---

## 文件内容查看

### cat - 显示文件全部内容

```bash
cat file                # 显示文件
cat -n file             # 显示行号
cat file1 file2         # 合并显示
cat > file              # 从键盘输入写入文件（Ctrl+D 结束）
```

### less / more - 分页查看

```bash
less file               # 分页查看（推荐）
more file               # 分页查看（较老）

# 在 less 中：
# 空格/下箭头    下一页
# 上箭头        上一页
# /pattern      搜索
# n             下一个匹配
# q             退出
```

### head / tail - 查看首尾

```bash
head file               # 默认显示前 10 行
head -n 20 file         # 显示前 20 行
head -c 100 file        # 显示前 100 字节

tail file               # 默认显示后 10 行
tail -n 20 file         # 显示后 20 行
tail -f file            # 实时监控文件（看日志很有用）
```

### wc - 统计

```bash
wc file                 # 行数、单词数、字节数
wc -l file              # 只显示行数
wc -w file              # 只显示单词数
wc -c file              # 只显示字节数
```

---

## 搜索查找命令

### grep - 文本搜索

```bash
grep "pattern" file             # 搜索内容
grep -r "text" /path/           # 递归搜索目录
grep -i "hello" file            # 忽略大小写
grep -n "line" file             # 显示行号
grep -v "exclude" file          # 反向匹配
grep -c "pattern" file          # 统计匹配数
grep -l "text" *.txt            # 只显示文件名
```

### find - 查找文件

```bash
find /path -name "*.txt"        # 按名称查找
find . -type f                  # 查找所有文件
find . -type d                  # 查找所有目录
find . -mtime -7                # 最近7天修改的
find . -size +100M              # 大于100MB的文件
find . -name "*.log" -delete    # 查找并删除
```

### which / whereis - 查找命令

```bash
which ls                # 查找命令路径
whereis python          # 查找命令和相关文件
type cd                 # 查看命令类型
```

---

## 系统信息命令

```bash
uname -a                # 系统信息
hostname                # 主机名
whoami                  # 当前用户
date                    # 当前时间
uptime                  # 运行时间

df -h                   # 磁盘使用
du -sh /path            # 目录大小
free -h                 # 内存使用

top                     # 实时进程
ps aux                  # 进程列表
kill PID                # 终止进程

history                 # 命令历史
env                     # 环境变量
```

---

## 网络命令

```bash
ping google.com         # 测试连通
curl url                # 下载/请求
wget url                # 下载文件
ssh user@host           # 远程连接
scp file user@host:/    # 远程复制
```

---

## 组合使用

```bash
# 管道：前一个命令的输出作为后一个的输入
ls -la | grep ".txt"        # 查找 txt 文件
cat file | sort | uniq      # 排序去重
ps aux | grep nginx         # 查找进程

# 重定向
echo "hello" > file         # 输出到文件
echo "world" >> file        # 追加到文件
command 2> error.log        # 错误输出到文件
command &> all.log          # 所有输出到文件
```

---

## 动手练习

1. 创建一个目录结构（项目文件夹）
2. 用 `find` 查找特定类型的文件
3. 用 `grep` 在日志文件中搜索错误
4. 用管道组合命令统计文件数量

---

## 自测清单

- [ ] 我能用 ls 查看目录内容
- [ ] 我能用 cp/mv/rm 操作文件
- [ ] 我能用 cat/less 查看文件内容
- [ ] 我能用 grep 搜索文本
- [ ] 我能用 find 查找文件
- [ ] 我能用管道组合多个命令

---

## 下一步

完成本阶段后，进入 [03-shortcuts-cheatsheet](../../appendix/cheat-sheets/03-shortcuts-cheatsheet/) 学习快捷键和速查表。
