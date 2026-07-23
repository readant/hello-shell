# Shell 术语表

> 学习过程中遇到的术语解释，按字母排序。

---

## A

### Alias（别名）
命令的简称。例如 `alias ll='ls -la'` 后，输入 `ll` 等同于输入 `ls -la`。

### Arguments（参数）
传递给命令的值。例如 `cp file1.txt dir/` 中，`file1.txt` 和 `dir/` 是参数。

### AWK
一种文本处理语言，适合处理结构化数据（如日志、CSV）。名字来自三位创始人姓名首字母。

---

## B

### Bash
Bourne Again Shell，Linux 默认的 Shell 程序。macOS Catalina 之前也默认使用 Bash。

### Buffer（缓冲区）
终端显示内容的临时存储区域。分为屏幕缓冲区（你看到的）和滚动缓冲区（往上翻能看到的）。

---

## C

### Case Sensitivity（大小写敏感）
Linux 命令和文件名区分大小写。`File.txt` 和 `file.txt` 是两个不同文件。

### Chmod
Change Mode 的缩写，用于修改文件权限。`chmod +x script.sh` 添加执行权限。

### Cmdlet
PowerShell 中的命令，遵循 `Verb-Noun` 格式（如 `Get-Process`）。不是传统意义上的可执行文件。

### Command（命令）
告诉 Shell 执行某个操作的指令。如 `ls`、`cd`、`grep`。

---

## D

### Daemon（守护进程）
在后台持续运行的进程，不与终端交互。如 `sshd`（SSH 服务）、`nginx`。

### Dotfiles（点文件）
以 `.` 开头的配置文件，如 `.bashrc`、`.zshrc`、`.gitconfig`。通常用于存储用户偏好设置。

---

## E

### Environment Variable（环境变量）
存储在 Shell 环境中的键值对，对子进程可见。如 `PATH`、`HOME`、`USER`。

### Exit Code（退出码）
命令执行后的返回值。`0` 表示成功，非 `0` 表示失败。用 `$?` 查看上一条命令的退出码。

---

## F

### FIFO（命名管道）
First In First Out，一种特殊文件，用于进程间通信。也叫命名管道（named pipe）。

### Function（函数）
可重复调用的代码块。`greet() { echo "Hello $1"; }` 定义一个函数。

---

## G

### Globbing（通配符展开）
Shell 将 `*`、`?`、`[]` 等通配符展开为匹配的文件名。例如 `*.txt` 展开为所有 `.txt` 文件。

### GNU
GNU's Not Unix，一个自由软件项目，提供了大量 Linux 基础工具（Bash、coreutils 等）。

---

## H

### Here Document
一种在脚本中嵌入多行文本的方式。`cat << EOF` 和 `EOF` 之间的内容会作为输入。

### HOME
当前用户的主目录，用 `~` 表示。通常为 `/home/username`（Linux）或 `/Users/username`（macOS）。

---

## I

### I/O Redirection（I/O 重定向）
改变命令的输入或输出目标。`>` 重定向输出，`<` 重定向输入，`|` 管道连接。

### IPC（进程间通信）
Inter-Process Communication，进程之间交换数据的机制。Shell 中常用管道和 FIFO。

---

## K

### Kernel（内核）
操作系统的核心，管理硬件资源和进程调度。Shell 是内核的"外壳"，通过系统调用与内核交互。

---

## L

### Latch（信号陷阱）
即 `trap` 命令，用于捕获信号并在收到信号时执行特定操作。

### Load Average（平均负载）
系统在 1、5、15 分钟内的平均运行队列长度。`uptime` 命令可以查看。

---

## M

### Man Page（手册页）
命令的官方文档。使用 `man ls` 查看 `ls` 命令的手册。

### Merge（合并）
将多个分支或文件的修改合在一起。`git merge` 合并分支。

---

## N

### Nginx
一个高性能的 Web 服务器和反向代理服务器。

### Nohup
No Hang Up，让命令在退出终端后继续运行。`nohup ./script.sh &`。

---

## P

### PATH
环境变量，告诉 Shell 到哪些目录寻找可执行命令。用 `echo $PATH` 查看。

### Pipe（管道）
用 `|` 将一个命令的输出作为另一个命令的输入。如 `ls | grep ".txt"`。

### Pipefail
`set -o pipefail` 让管道中任意命令失败时整个管道失败，而不是只看最后一个命令。

### Prompt（提示符）
Shell 等待你输入时显示的符号，通常是 `$` 或 `#`。可以通过 `PS1` 变量自定义。

### PS1
Shell 的主提示符变量。修改它可以自定义终端显示的样式。

---

## Q

### Quoting（引号）
Shell 中的引号规则：双引号 `"` 解析变量，单引号 `'` 原样输出，反引号 `` ` `` 或 `$()` 执行命令替换。

---

## R

### Recursive（递归）
不断调用自身的操作。如 `grep -r` 递归搜索目录，`rm -rf` 递归删除。

### Regex（正则表达式）
用于匹配文本模式的表达式。Shell 中 `grep`、`sed`、`awk` 都支持正则。

### Root
超级用户，拥有系统最高权限。用 `sudo` 临时以 root 身份执行命令。

---

## S

### Script（脚本）
包含一系列命令的文本文件，按顺序执行。如 Bash 脚本、PowerShell 脚本。

### Set
Shell 内置命令，用于修改 Shell 行为。如 `set -e`（出错即退出）、`set -x`（调试模式）。

### Shebang
脚本第一行的 `#!`，告诉系统用哪个解释器执行。如 `#!/bin/bash`。

### Signal（信号）
进程间通信的简单机制。常见信号：`SIGINT`（Ctrl+C）、`SIGTERM`（终止）、`SIGHUP`（挂起）。

### Source（源文件）
在当前 Shell 中执行脚本文件，而不是在子 Shell 中。使脚本中的变量和函数生效。

### SSH
Secure Shell，安全的远程连接协议。默认端口 22。

---

## T

### Trap
Shell 内置命令，用于捕获信号。`trap 'echo "退出"' EXIT` 在脚本退出时执行清理。

### Tmux
Terminal Multiplexer，终端复用器。可以在一个终端中创建多个会话、窗口和面板。

---

## U

### Umask
设置文件创建时的默认权限掩码。`umask 022` 意味着新建文件权限为 `644`，目录为 `755`。

### URI / URL
Uniform Resource Identifier / Locator，资源的地址。如 `https://github.com`。

---

## V

### Variable（变量）
存储数据的容器。Shell 中赋值不需要加类型，`name="hello"` 即可。

### Vim
一种强大的终端文本编辑器。学习曲线陡峭，但效率极高。`vimtutor` 是内置教程。

---

## W

### Wildcard（通配符）
匹配文件名的特殊字符：`*` 匹配任意字符，`?` 匹配单个字符，`[abc]` 匹配括号内任意一个。

### WSL
Windows Subsystem for Linux，Windows 上运行 Linux 的兼容层。推荐 WSL2。

---

## Z

### Zsh
Z Shell，Bash 的增强版，macOS 默认 Shell。支持更好的补全、主题和插件。
