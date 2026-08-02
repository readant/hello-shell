# GNU Screen

> 终端复用器，tmux 的前辈。功能类似但配置更简单。

## 什么是 Screen

Screen 是一个终端复用器，和 tmux 作用一样：

- 一个终端窗口中创建多个会话
- 断开连接后会话继续运行
- 适合远程服务器工作

tmux 是目前更主流的选择，但很多老服务器只预装了 Screen，了解一下没坏处。

## 基础操作

```bash
# 创建新会话
screen -S work          # 创建名为 work 的会话

# 查看会话列表
screen -ls

# 附加到会话
screen -r work          # 附加到 work 会话
screen -r               # 附加到最近的会话

# 分离会话（在 screen 内）
Ctrl+A, D               # 分离当前会话

# 终止会话
screen -X -S work quit  # 终止指定会话
```

## 快捷键

Screen 的快捷键都以 `Ctrl+A` 为前缀：

```
会话:
  Ctrl+A, D        分离会话
  Ctrl+A,ls        列出会话
  Ctrl+A,r         恢复会话

窗口:
  Ctrl+A,c         新建窗口
  Ctrl+A,n         下一个窗口
  Ctrl+A,p         上一个窗口
  Ctrl+A,0-9       切换到指定窗口
  Ctrl+A,A         重命名窗口

面板:
  Ctrl+A,S         水平分割
  Ctrl+A,|         垂直分割（需要 config）
  Ctrl+A,Tab       切换面板

其他:
  Ctrl+A,k         关闭当前窗口
  Ctrl+A,[         进入复制模式（可滚动）
  Ctrl+A,?         显示快捷键列表
```

## 配置文件

```bash
# ~/.screenrc

# 关闭开始画面
startup_message off

# 支持 256 色
term screen-256color

# 设置滚动缓冲区
defscrollback 10000

# 状态栏
hardstatus alwayslastline
hardstatus string '%{= kG}[%{G}%H%{g}][%= %{= kw}%?%-Lw%?%{r}(%{W}%n*%f%t%?(%u)%?%{r})%{w}%?%+Lw%?%?%= %{g}][%{B}%Y-%m-%d %{W}%c%{g}]'
```

## Screen vs tmux

| 特性 | Screen | tmux |
| ------ | -------- | ------ |
| 默认安装 | 很多服务器自带 | 需要额外安装 |
| 配置复杂度 | 简单 | 稍复杂 |
| 插件生态 | 少 | 丰富（TPM） |
| 面板操作 | 基础 | 强大 |
| 社区活跃度 | 低 | 高 |

**建议：** 新项目用 tmux，遇到只装了 Screen 的老服务器再用 Screen。
