# 第五阶段：多任务管理 - tmux

## 本阶段目标
- 理解 tmux 的作用和优势
- 掌握会话、窗口、面板操作
- 学会配置和优化 tmux
- 实现远程工作不中断

---

## tmux 是什么

tmux (Terminal Multiplexer) 是一个终端复用器，允许你：
- 在一个终端窗口中创建多个会话
- 窗口可以分割成多个面板
- 断开连接后会话继续运行
- 非常适合远程服务器工作

### 为什么需要 tmux

```
不用 tmux：
┌─────────────────────┐
│ SSH 连接服务器        │
│ 运行长时间任务        │
│ 网络断开！           │
│ 任务中断，需要重来    │
└─────────────────────┘

用 tmux：
┌─────────────────────┐
│ SSH 连接服务器        │
│ tmux new -s work    │
│ 运行长时间任务        │
│ 网络断开！           │
│ 任务继续运行         │
│ 重新连接，tmux attach│
│ 任务还在！           │
└─────────────────────┘
```

---

## 核心概念

```
tmux 服务器
├── 会话 (Session)          # 一个完整的工作环境
│   ├── 窗口 (Window)       # 类似浏览器标签页
│   │   ├── 面板 (Pane)     # 窗口内的分割区域
│   │   └── 面板
│   └── 窗口
└── 会话
```

| 概念 | 说明 |
|------|------|
| **服务器 (Server)** | tmux 后台进程，管理所有会话 |
| **会话 (Session)** | 一个独立的工作环境，可包含多个窗口 |
| **窗口 (Window)** | 类似标签页，当前可见 |
| **面板 (Pane)** | 窗口内的分割区域，可同时显示多个命令 |

---

## 基础操作

### 会话管理

```bash
# 创建新会话
tmux new -s work          # 创建名为 work 的会话
tmux new                  # 创建匿名会话

# 查看会话列表
tmux ls                   # 或 tmux list-sessions

# 附加到已有会话
tmux attach -t work       # 附加到 work 会话
tmux a                    # 附加到最近的会话

# 分离会话（在 tmux 内）
Ctrl+B, d                 # 分离当前会话

# 杀死会话
tmux kill-session -t work
```

### 窗口操作

```bash
# 在 tmux 中使用（前缀键 Ctrl+B）

# 窗口管理
c           # 创建新窗口
,           # 重命名当前窗口
w           # 列出所有窗口
n           # 下一个窗口
p           # 上一个窗口
0-9         # 切换到指定编号的窗口

# 窗口切换
&           # 关闭当前窗口
```

### 面板操作

```bash
# 在 tmux 中使用（前缀键 Ctrl+B）

# 分割面板
%           # 水平分割（左右）
"           # 垂直分割（上下）

# 切换面板
o           # 切换到下一个面板
方向键       # 按方向切换

# 调整面板大小
Ctrl+方向键  # 微调
Alt+方向键   # 调整大小

# 其他操作
x           # 关闭当前面板
z           # 最大化/还原面板
q           # 显示面板编号
```

---

## 常用快捷键速查

```
tmux 前缀键：Ctrl+B

会话:
  new -s name     新建会话
  ls              列出会话
  attach -t name  附加会话
  detach          分离会话
  kill-session    终止会话

窗口:
  c               新建窗口
  ,               重命名窗口
  n/p             下/上一个窗口
  w               列出窗口
  &               关闭窗口

面板:
  %               水平分割
  "               垂直分割
  x               关闭面板
  z               最大化/还原
  方向键           切换面板
  Ctrl+方向键      调整大小
```

---

## 配置优化

### 配置文件位置

```
~/.tmux.conf
```

### 推荐配置

```bash
# ~/.tmux.conf

# -------- 基础设置 --------
# 修改前缀键为 Ctrl+A（更方便）
unbind C-b
set -g prefix C-a
bind C-a send-prefix

# 开启 256 色支持
set -g default-terminal "screen-256color"

# 从 1 开始编号（0 太远了）
set -g base-index 1
setw -g pane-base-index 1

# 自动重编号窗口
set -g renumber-windows on

# -------- 快捷键优化 --------
# 用 | 和 - 分割面板（更直观）
bind | split-window -h -c "#{pane_current_path}"
bind - split-window -v -c "#{pane_current_path}"

# 用 vim 方向键切换面板
bind h select-pane -L
bind j select-pane -D
bind k select-pane -U
bind l select-pane -R

# 快速重载配置
bind r source-file ~/.tmux.conf \; display "Config reloaded!"

# -------- 外观设置 --------
# 状态栏样式
set -g status-style bg=colour235,fg=colour136
set -g status-left "#[fg=green]#S "
set -g status-right "#[fg=yellow]%Y-%m-%d %H:%M"

# 面板边框
set -g pane-border-style fg=colour240
set -g pane-active-border-style fg=colour33

# 消息样式
set -g message-style bg=colour235,fg=colour166

# -------- 其他设置 --------
# 减少延迟
set -sg escape-time 0

# 历史记录行数
set -g history-limit 10000

# 启用鼠标（可选）
set -g mouse on
```

### 应用配置

```bash
# 重新加载配置
tmux source-file ~/.tmux.conf

# 或在 tmux 中
Ctrl+B, 然后输入 :source-file ~/.tmux.conf
```

---

## 实用插件

### TPM (Tmux Plugin Manager)

```bash
# 安装 TPM
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

# 在 ~/.tmux.conf 中添加插件
set -g @plugin 'tmux-plugins/tpm'
set -g @plugin 'tmux-plugins/tmux-sensible'
set -g @plugin 'tmux-plugins/tmux-resurrect'

# 安装插件
# 在 tmux 中按 Ctrl+B, I（大写 I）
```

### 推荐插件

| 插件 | 功能 |
|------|------|
| tmux-sensible | 基础改进 |
| tmux-resurrect | 保存/恢复会话 |
| tmux-continuum | 自动保存 |
| tmux-yank | 复制到系统剪贴板 |
| tmux-prefix-highlight | 前缀键提示 |

---

## tmux-resurrect 使用

```bash
# 保存会话
Ctrl+B, Ctrl+s

# 恢复会话
Ctrl+B, Ctrl+r

# 自动保存（在 ~/.tmux.conf 中）
set -g @continuum-restore 'on'
```

---

## 常见使用场景

### 场景1：远程服务器工作

```bash
# SSH 连接服务器
ssh user@server

# 创建会话
tmux new -s work

# 执行长时间任务
./long-running-script.sh

# 按 Ctrl+B, d 分离

# 重新连接
ssh user@server
tmux attach -t work
```

### 场景2：多任务并行

```bash
# 创建窗口 1：编辑代码
vim main.py

# 创建窗口 2：运行测试
Ctrl+B, c
pytest tests/

# 创建窗口 3：查看日志
Ctrl+B, c
tail -f app.log

# 快速切换
Ctrl+B, 1  # 到窗口 1
Ctrl+B, 2  # 到窗口 2
```

### 场景3：同时查看多个文件

```bash
# 分割面板
Ctrl+B, %
vim file1.txt

# 切换到右边
Ctrl+B, o
vim file2.txt

# 水平分割
Ctrl+B, "
vim file3.txt
```

---

## 动手练习

### 练习1：基础会话操作

```bash
# 1. 创建会话
tmux new -s practice

# 2. 分离会话
# Ctrl+B, d

# 3. 查看会话
tmux ls

# 4. 重新连接
tmux attach -t practice
```

### 练习2：多面板工作

```bash
# 1. 分割成四个面板
Ctrl+B, "      # 上下分割
Ctrl+B, %      # 左右分割
Ctrl+B, o      # 切换面板

# 2. 每个面板运行不同命令
# 面板 1: htop
# 面板 2: watch df -h
# 面板 3: tail -f /var/log/syslog
# 面板 4: free -h
```

---

## 自测清单

- [ ] 我能创建和附加 tmux 会话
- [ ] 我能创建和切换窗口
- [ ] 我能分割和切换面板
- [ ] 我知道如何配置 .tmux.conf
- [ ] 我理解 tmux-resurrect 的作用

---

## 下一步

完成本阶段后，进入 [SSH指南](../06-ssh/SSH指南.md) 学习远程连接。
