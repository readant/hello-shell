# 第六阶段：远程连接 - SSH

## 本阶段目标
- 理解 SSH 工作原理
- 掌握密钥认证配置
- 学会免密登录设置
- 了解 SSH 配置优化

---

## SSH 是什么

SSH (Secure Shell) 是一种安全的远程连接协议，用于：
- 远程登录服务器
- 安全地传输文件
- 隧道和端口转发

### SSH 工作原理

```
┌──────────────────┐              ┌──────────────────┐
│    你的电脑       │              │    远程服务器      │
│   (客户端)       │   SSH 连接    │    (服务端)       │
│                  │ ──────────►  │                  │
│  ssh user@host   │              │  sshd 服务        │
│                  │              │  监听端口 22      │
└──────────────────┘              └──────────────────┘
```

---

## 基础用法

### 连接服务器

```bash
# 基础连接
ssh user@hostname
ssh user@192.168.1.100

# 指定端口（默认 22）
ssh -p 2222 user@hostname

# 使用域名
ssh user@server.example.com
```

### 远程执行命令

```bash
# 执行单条命令
ssh user@host "ls -la"

# 执行多条命令
ssh user@host "cd /var/log && ls -la"

# 管道操作
cat local.txt | ssh user@host "cat > remote.txt"
```

### 退出会话

```bash
# 方法1：输入 exit
exit

# 方法2：快捷键
Ctrl+D

# 方法3：强制断开
~.      # 在新行输入
```

---

## 密钥认证

### 为什么使用密钥

| 方式 | 优点 | 缺点 |
|------|------|------|
| 密码认证 | 简单 | 每次要输入密码，不安全 |
| 密钥认证 | 安全、免密 | 需要配置 |

### 生成密钥对

```bash
# 生成 RSA 密钥
ssh-keygen -t rsa -b 4096 -C "your_email@example.com"

# 生成 Ed25519 密钥（更安全、更快）
ssh-keygen -t ed25519 -C "your_email@example.com"

# 交互式过程
Generating public/private ed25519 key pair.
Enter file in which to save the key (/home/user/.ssh/id_ed25519): [回车]
Enter passphrase (empty for no passphrase): [输入密码或回车]
Enter same passphrase again: [确认]
```

### 密钥文件位置

```
~/.ssh/
├── id_rsa            # 私钥（绝对不能泄露！）
├── id_rsa.pub        # 公钥（可以分享）
├── id_ed25519        # Ed25519 私钥
├── id_ed25519.pub    # Ed25519 公钥
├── known_hosts       # 已知主机
├── authorized_keys   # 授权的公钥
└── config            # SSH 配置文件
```

---

## 配置免密登录

### 步骤1：复制公钥到服务器

```bash
# 方法1：ssh-copy-id（推荐）
ssh-copy-id user@hostname
ssh-copy-id -i ~/.ssh/id_ed25519.pub user@hostname

# 方法2：手动复制
cat ~/.ssh/id_ed25519.pub | ssh user@host "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys"
```

### 步骤2：验证免密登录

```bash
# 现在应该不需要密码了
ssh user@hostname
```

### 步骤3：禁用密码登录（可选，更安全）

```bash
# 在服务器上编辑 /etc/ssh/sshd_config
PasswordAuthentication no
PubkeyAuthentication yes

# 重启 SSH 服务
sudo systemctl restart sshd
```

---

## SSH 配置文件

### 配置文件位置

```
~/.ssh/config
```

### 基础配置

```bash
# ~/.ssh/config

# 默认配置
Host *
    ServerAliveInterval 60
    ServerAliveCountMax 3

# 特定服务器配置
Host myserver
    HostName 192.168.1.100
    User admin
    Port 22
    IdentityFile ~/.ssh/id_ed25519

# 工作服务器
Host work
    HostName work.example.com
    User developer
    Port 2222
    ForwardAgent yes

# GitHub
Host github.com
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519_github
```

### 使用配置

```bash
# 配置后，可以直接用别名连接
ssh myserver          # 等同于 ssh admin@192.168.1.100
ssh work             # 等同于 ssh -p 2222 developer@work.example.com
```

### 常用配置项

| 配置项 | 说明 |
|--------|------|
| `HostName` | 主机名或 IP |
| `User` | 登录用户 |
| `Port` | 端口号 |
| `IdentityFile` | 私钥文件路径 |
| `ServerAliveInterval` | 心跳间隔（秒） |
| `ServerAliveCountMax` | 无响应次数 |
| `ForwardAgent` | 转发代理 |
| `LocalForward` | 本地端口转发 |
| `RemoteForward` | 远程端口转发 |

---

## 端口转发

### 本地端口转发

将本地端口映射到远程服务器：

```bash
# 语法
ssh -L local_port:destination:dest_port user@host

# 例子：访问本地 8080 端口，实际访问远程的 80 端口
ssh -L 8080:localhost:80 user@server

# 例子：访问本地 3307，实际访问远程 MySQL
ssh -L 3307:localhost:3306 user@server
```

### 远程端口转发

将远程端口映射到本地：

```bash
# 语法
ssh -R remote_port:destination:dest_port user@host

# 例子：远程 9090 端口转发到本地 80 端口
ssh -R 9090:localhost:80 user@server
```

### 动态端口转发（SOCKS 代理）

```bash
# 创建 SOCKS 代理
ssh -D 1080 user@server

# 配置浏览器使用 SOCKS5 代理：127.0.0.1:1080
```

---

## 安全建议

### 1. 使用密钥认证

```bash
# 生成 Ed25519 密钥
ssh-keygen -t ed25519

# 复制公钥
ssh-copy-id user@server
```

### 2. 禁用密码登录

```bash
# /etc/ssh/sshd_config
PasswordAuthentication no
```

### 3. 使用非标准端口

```bash
# 修改 sshd_config
Port 2222

# 然后连接
ssh -p 2222 user@server
```

### 4. 使用 Fail2ban

```bash
# 安装 fail2ban
sudo apt install fail2ban

# 启动服务
sudo systemctl start fail2ban
```

### 5. 限制用户登录

```bash
# /etc/ssh/sshd_config
AllowUsers admin deploy
```

---

## SCP - 安全复制

```bash
# 复制文件到服务器
scp file.txt user@host:/remote/path/

# 从服务器复制文件
scp user@host:/remote/file.txt /local/path/

# 复制目录
scp -r /local/dir user@host:/remote/path/

# 使用指定端口
scp -P 2222 file.txt user@host:/remote/path/
```

---

## SSH 管理技巧

### 查看连接

```bash
# 查看当前连接
ss -tulnp | grep ssh
netstat -tulnp | grep ssh

# 查看 SSH 进程
ps aux | grep sshd
```

### 终止连接

```bash
# 终止指定连接
sudo kill <PID>

# 终止所有来自某 IP 的连接
sudo who | grep "pts/*" | awk '{print $2}' | xargs -I {} sudo pkill -t {}
```

---

## 动手练习

### 练习1：生成密钥对

```bash
# 1. 生成 Ed25519 密钥
ssh-keygen -t ed25519 -C "my练习密钥"

# 2. 查看生成的文件
ls -la ~/.ssh/

# 3. 查看公钥内容
cat ~/.ssh/id_ed25519.pub
```

### 练习2：配置 SSH

```bash
# 1. 创建配置文件
vim ~/.ssh/config

# 2. 添加服务器配置
Host test
    HostName 192.168.1.100
    User testuser

# 3. 测试连接
ssh test
```

---

## 自测清单

- [ ] 我能用 SSH 连接远程服务器
- [ ] 我能生成 SSH 密钥对
- [ ] 我能配置免密登录
- [ ] 我能编写 SSH config 文件
- [ ] 我知道端口转发的基本用法

---

## 下一步

完成本阶段后，进入 [07-practice-projects](../07-practice-projects/) 进行综合实战。
