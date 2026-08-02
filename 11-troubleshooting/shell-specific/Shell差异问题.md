# Shell 特定问题

> 不同 Shell（Bash、Zsh、PowerShell）之间的差异导致的问题。

---

## 问题 1：Bash 和 Zsh 脚本不兼容

**场景：** 在 Bash 下能跑的脚本，换到 Zsh 报错。

**常见差异：**

```bash
# 数组索引：Bash 从 0 开始，Zsh 从 1 开始
arr=(a b c)
echo ${arr[1]}    # Bash 输出 a，Zsh 输出 b

# 解决方案：脚本开头指定 Bash
#!/bin/bash
```

## 问题 2：Windows 路径和 Linux 路径混用

**场景：** 在 Git Bash 或 WSL 中使用了 Windows 路径格式。

```bash
# 错误写法（Windows 风格）
cd C:\Users\name\Documents

# 正确写法（Git Bash）
cd /c/Users/name/Documents

# 正确写法（WSL）
cd /mnt/c/Users/name/Documents
```

## 问题 3：行尾符 CRLF vs LF

**场景：** 脚本在 Linux 下报错 `^M: command not found`。

**原因：** Windows 用 CRLF（`\r\n`），Linux 用 LF（`\n`），多余的 `\r` 被当成命令的一部分。

**解决方案：**

```bash
# 查看是否有 ^M
cat -A script.sh

# 转换行尾符
dos2unix script.sh

# 或者用 sed
sed -i 's/\r$//' script.sh
```

## 问题 4：PowerShell 和 Bash 命令混淆

**常见混淆：**

| 操作 | Bash | PowerShell |
| ------ | ------ | ------------ |
| 列出文件 | `ls` | `Get-ChildItem` 或 `ls`（别名） |
| 删除文件 | `rm file` | `Remove-Item file` |
| 复制文件 | `cp src dest` | `Copy-Item src dest` |
| 查看内容 | `cat file` | `Get-Content file` |
| 环境变量 | `$VAR` | `$env:VAR` |
| 路径分隔符 | `/` | `\` |

## 问题 5：单引号和双引号行为不同

```bash
name="World"

# 双引号：解析变量
echo "Hello, $name"     # 输出: Hello, World

# 单引号：原样输出
echo 'Hello, $name'     # 输出: Hello, $name

# 在 Zsh 中，单引号内也可以用 ${} 解析（和 Bash 不同）
echo 'Hello, ${name}'   # Zsh 输出: Hello, World
```

## 问题 6：`source` 命令在不同 Shell 中的写法

```bash
# Bash
source script.sh
. script.sh

# Zsh（兼容 Bash）
source script.sh

# PowerShell
. .\script.ps1
```
