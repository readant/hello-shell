# 第一阶段：基础概念

## 本阶段目标

- 理解 Shell 和 Shell 脚本的概念
- 掌握脚本的基本结构
- 学会编写和执行第一个脚本

## 📖 学习内容

### 1. 什么是 Shell？

Shell 是一个**命令行解释器**，它接收用户输入的命令并将其传递给操作系统执行。

**常见 Shell 类型：**

| Shell | 特点 |
| ------- | ------ |
| Bash | Linux 默认 Shell，功能强大 |
| Zsh | macOS 默认，兼容 Bash，功能更丰富 |
| sh | 最基础的 Unix Shell |
| PowerShell | Windows 原生，面向对象 |
| Fish | 用户友好，自动补全强 |

### 2. 什么是 Shell 脚本？

Shell 脚本是将一系列 Shell 命令写入文件，按顺序执行的程序。

**脚本的优势：**

- 自动化重复任务
- 减少人为错误
- 可复用、可分享
- 便于版本控制

### 3. shebang 是什么？

脚本第一行的 `#!/bin/bash` 叫做 shebang（或 hashbang）。

```bash
#!/bin/bash
# 这行告诉系统用 /bin/bash 来执行这个脚本
echo "Hello, World!"
```

**其他常见 shebang：**

```bash
#!/bin/sh      # 使用基础 sh
#!/usr/bin/env bash  # 在 PATH 中查找 bash（更便携）
#!/usr/bin/env python3  # Python 脚本
```

### 4. 脚本执行方式

```bash
# 方式1：赋予执行权限后直接运行
chmod +x script.sh   # 赋予执行权限
./script.sh          # 执行脚本

# 方式2：作为 bash 参数执行
bash script.sh

# 方式3：通过 sh 执行（兼容模式）
sh script.sh

# 方式4：使用 source 执行（在当前 shell 中）
source script.sh
```

## 动手练习

### 练习1：Hello World

在 `examples/` 目录下创建 `hello.sh`，输出你的名字。

### 练习2：系统信息

创建 `system-info.sh`，输出当前日期、用户名、工作目录。

### 练习3：交互脚本

创建 `greet.sh`，询问用户姓名并打招呼。

## ✅ 自测清单

- [ ] 我能说出 Shell 和终端的区别
- [ ] 我知道 shebang 的作用
- [ ] 我能独立创建并执行一个 .sh 文件
- [ ] 我理解 `chmod +x` 的含义

## 下一步

完成本阶段后，进入 [核心语法](../../../03-core-syntax/02-syntax/核心语法.md) 学习变量、条件、循环等核心语法。
