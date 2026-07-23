# 第一阶段：终端基础

## 本阶段目标

- 理解终端、Shell、命令行的关系
- 学会选择和安装终端软件
- 掌握命令的基本格式
- 学会文件系统导航

---

## 核心概念

### 终端 vs Shell vs 命令行

```
┌─────────────────────────────────────────┐
│           你看到的界面                    │
│         (终端模拟器 Terminal)             │
│  ┌─────────────────────────────────┐    │
│  │       命令执行的地方              │    │
│  │        (Shell)                   │    │
│  │  ┌─────────────────────────┐    │    │
│  │  │   你输入的命令和输出      │    │    │
│  │  │    (命令行界面 CLI)       │    │    │
│  │  └─────────────────────────┘    │    │
│  └─────────────────────────────────┘    │
└─────────────────────────────────────────┘
```

| 概念 | 是什么 | 常见例子 |
|------|--------|----------|
| **终端模拟器** | 显示命令行界面的窗口程序 | Windows Terminal, iTerm2, GNOME Terminal |
| **Shell** | 解释执行命令的程序 | Bash, Zsh, PowerShell, Fish |
| **命令行** | 你与 Shell 交互的方式 | 输入命令、看到输出 |

### 常见终端模拟器

**Windows**

- **Windows Terminal** - 微软官方，支持多标签、分屏、自定义
- **Git Bash** - 随 Git 安装，模拟 Linux 环境
- **Cmder** - 便携式终端，界面美观

**macOS**

- **Terminal.app** - 系统自带
- **iTerm2** - 功能强大，高度可定制
- **Kitty** - GPU 加速，性能优秀

**Linux**

- **GNOME Terminal** - GNOME 默认
- **Konsole** - KDE 默认
- **Alacritty** - GPU 加速，极简

---

## 命令的基本结构

```bash
命令 [选项] [参数]

# 例子
ls -l /home           # 命令=ls, 选项=-l, 参数=/home
grep -r "hello" .     # 命令=grep, 选项=-r, 参数="hello" 和 .
cp file1.txt dir/     # 命令=cp, 参数=file1.txt 和 dir/
```

### 命令类型

```bash
# 1. 内置命令（Shell 自带）
cd, echo, export, alias, history

# 2. 外部命令（独立程序）
ls, grep, find, cat, vim

# 3. 查看命令类型
type ls          # ls is /usr/bin/ls (外部)
type cd          # cd is a shell builtin (内置)
which ls         # /usr/bin/ls (路径)
```

---

## 文件系统导航

### 目录结构

```
/                   # 根目录
├── home/           # 用户主目录（Linux/macOS）
│   └── username/   # 你的主目录，用 ~ 表示
├── etc/            # 系统配置文件
├── var/            # 可变数据（日志、缓存）
├── tmp/            # 临时文件
├── usr/            # 用户程序
├── bin/            # 基本命令
└── ...             # 其他目录
```

### 导航命令

```bash
pwd                 # 显示当前目录
cd /path            # 切换到指定目录
cd                  # 回到主目录
cd ..               # 回到上级目录
cd -                # 回到上一次的目录
ls                  # 列出当前目录内容
ll                  # 列出详细信息（别名）
```

### 路径表示

```bash
# 绝对路径（从根目录开始）
/home/user/documents/report.txt

# 相对路径（从当前目录开始）
./documents/report.txt      # 当前目录下的
../downloads/file.txt       # 上级目录下的

# 特殊路径
~                 # 主目录（/home/user）
~/Documents       # /home/user/Documents
-                # 上一次所在目录
.                # 当前目录
..               # 上级目录
```

---

## 动手练习

### 练习1：探索你的系统

```bash
# 1. 你在哪里？
pwd

# 2. 看看有什么
ls

# 3. 进入用户目录
cd ~

# 4. 看看用户目录有什么
ls -la

# 5. 回到上一个目录
cd -
```

### 练习2：创建你的第一个目录

```bash
# 1. 创建练习目录
mkdir terminal-practice

# 2. 进入目录
cd terminal-practice

# 3. 创建文件
touch hello.txt

# 4. 确认文件存在
ls -l
```

---

## 自测清单

- [ ] 我能说出终端、Shell、命令行的区别
- [ ] 我知道如何查看当前目录（pwd）
- [ ] 我能切换目录（cd）
- [ ] 我能列出目录内容（ls）
- [ ] 我能创建目录（mkdir）和文件（touch）
- [ ] 我理解绝对路径和相对路径

---

## 下一步

完成本阶段后，进入 [05-practical-skills](../../../05-practical-skills/) 学习更多实用命令。
