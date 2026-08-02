# Hello-Shell

<p align="center">
  <strong>一套系统化的 Shell 学习笔记</strong><br>
  <em>专为中文自学者整理 · 从零基础到写出自动化脚本</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/35_个可运行脚本-边学边练-ff6f00?style=for-the-badge" alt="可运行脚本">
  <img src="https://img.shields.io/badge/三环境覆盖-Windows%20%7C%20Linux%20%7C%20macOS-0078d4?style=for-the-badge" alt="环境">
  <img src="https://img.shields.io/badge/MIT_协议-自由使用-00ab6b?style=for-the-badge" alt="license">
</p>

---

## 这是什么

我在学 Shell 的过程中，把零散的知识点整理成了这份笔记。一个人学容易走弯路，记下来至少能帮到同样在学的人。

和一般教程不太一样的地方：

- 每个章节标了**预计学习时间**，方便你安排进度
- 示例不是截图，是 **35 个可以 clone 下来直接跑的脚本**
- 附带 **9 道练习题**和参考答案，边学边练
- 同时覆盖 **Windows / WSL2 / Kali** 三个环境，不用自己到处找资料对比

你已经会的部分可以跳过，直接从不会的地方开始。

---

## 学完能写什么

> 以下是仓库里的几个脚本示例，让你感受一下学到不同阶段能做什么。

**入门** — 第一天就能写：

```bash
#!/bin/bash
echo "Hello, World!"
echo "今天开始学 Shell"
```

**进阶** — 学完核心语法：

```bash
#!/bin/bash
# 自动备份：按日期归档，支持压缩
BACKUP_DIR="/backup/$(date +%Y%m%d)"
mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/home.tar.gz" ~/Documents ~/Desktop
echo "备份完成: $BACKUP_DIR"
```

**实战** — 综合运用所有技能：

```bash
#!/bin/bash
# 系统监控：CPU、内存、磁盘一览
echo "=== 系统资源 ==="
echo "CPU: $(top -bn1 | grep 'Cpu(s)' | awk '{print $2}')%"
echo "内存: $(free -m | awk 'NR==2{printf "%.1f%%", $3*100/$2}')"
echo "磁盘: $(df -h / | awk 'NR==2{print $5}')"
```

---

## 学习路径

```
 第一阶段 入门 (1-3 天)                    第二阶段 打基础 (1-2 周)
 ┌────────────────────────┐                ┌────────────────────────┐
 │ 01 什么是 Shell        │                │ 03 变量、循环、函数    │
 │ 02 搭建你的学习环境    │    ───────►    │ 04 PowerShell 专项     │
 └────────────────────────┘                │ 05 管道、文本处理      │
                                           └────────────────────────┘

 第三阶段 进阶 (3-4 周)                    第四阶段 实战 (5-6 周)
 ┌────────────────────────┐                ┌────────────────────────┐
 │ 06 信号、调试、安全    │                │ 09 SSH 远程连接        │
 │ 07 环境美化与配置      │    ───────►    │ 10 实战项目 × 3       │
 │ 08 tmux 多任务管理     │                │ 11 常见问题排错        │
 └────────────────────────┘                └────────────────────────┘
```

> 不知道从哪开始？先看 [`quick-start.md`](quick-start.md) 搭环境，然后从 `01-foundations/` 按顺序往下走。

---

## 目录一览

```
├── 01-foundations/          基础概念 · 什么是 Shell、终端、脚本
├── 02-environments/         环境搭建 · PowerShell / WSL2 / Kali / Git Bash
├── 03-core-syntax/          核心语法 · 变量、条件、循环、函数、数组
├── 04-powershell/           PowerShell · Cmdlet、模块、脚本编写
├── 05-practical-skills/     实用技能 · 管道、grep、sed、awk、正则
├── 06-advanced/             进阶主题 · 信号、调试、性能、安全
├── 07-configuration/        环境美化 · 主题、插件、Dotfiles 管理
├── 08-multiplexing/         多任务管理 · tmux / Screen
├── 09-remote-connections/   远程连接 · SSH、密钥管理、端口转发
├── 10-projects/             实战项目 · 备份工具、系统监控、日志分析
├── 11-troubleshooting/      常见问题 · 权限/网络/Shell差异/性能排错
├── 12-resources/            学习资源 · 书籍、课程、工具推荐
├── appendix/                附录 · 速查表、练习题、术语表
├── quick-start.md
├── CONTRIBUTING.md
└── LICENSE
```

每个章节包含：**理论讲解**（大白话）+ **示例脚本**（可运行、有注释）+ **动手练习**

---

## 实战项目

| 项目 | 难度 | 你会用到 |
| ------ | ------ | --------- |
| **自动备份工具** | ⭐ | cron 定时任务、tar 压缩、增量备份逻辑 |
| **系统监控脚本** | ⭐⭐ | 进程管理、数据采集、格式化输出 |
| **日志分析器** | ⭐⭐⭐ | grep/awk 文本处理、正则、统计报告 |

> 代码在 [`10-projects/`](10-projects/) 目录下，每个脚本都有详细注释，可以直接 `--help` 查看用法。

## 常见问题

**完全没基础能学吗？**
能。第一个脚本只需要一行 `echo "Hello"`。

**Windows 和 Linux 有区别吗？**
有。但这份笔记三环境都讲，你会同时掌握两边。

**要学多久？**

- 1-2 周：能写简单脚本
- 4-6 周：能解决日常问题
- 更久：持续实践，越来越强

**GitHub 访问慢？**
用镜像加速或下载 ZIP，详见 [`quick-start.md`](quick-start.md)。

---

## 欢迎一起完善

一个人整理难免有疏漏，这份笔记需要大家的帮助：

- 发现错误或过时的内容？
- 有好的学习资源想推荐？
- 某个知识点觉得可以讲得更清楚？

不管大小改动都欢迎，查看 [`CONTRIBUTING.md`](CONTRIBUTING.md) 了解如何参与。

> 你的每一条修改都会帮助到后来的学习者。

---

## 开源协议

[MIT 许可证](LICENSE) — 自由使用、修改、分享。
