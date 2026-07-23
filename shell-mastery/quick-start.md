# 快速开始

> 5 分钟搭好环境，然后运行你的第一个脚本。

---

## 选择环境

### Git Bash（最省事）

已经有 Git？那你已经有 Shell 了。

```bash
bash --version  # 能看到版本号就行
```

没装？下载 [Git for Windows](https://git-scm.com/download/win)（国内慢用[镜像](https://registry.npmmirror.com/binary.html?path=git-for-windows/)），安装时保持默认选项。装完后在任意文件夹右键 → `Open Git Bash here`。

### WSL2（推荐）

完整 Linux 环境，一劳永逸。

```powershell
# PowerShell（管理员）运行：
wsl --install
# 重启电脑，等 Ubuntu 自动装好（3-5 分钟）
# 首次启动设置用户名和密码
```

验证：
```bash
lsb_release -a  # 看到 Ubuntu 版本信息就成功了
```

> 如果报错，先去「启用或关闭 Windows 功能」勾选「适用于 Linux 的 Windows 子系统」和「虚拟机平台」，重启再试。

### Kali Linux（安全方向）

```powershell
wsl --install -d kali-linux
```

### Docker（不影响主机）

```bash
docker run -it --name shell-learn ubuntu bash
# 退出后再次进入：docker start -ai shell-learn
```

---

## 运行第一个脚本

```bash
cd shell-mastery
bash 01-foundations/what-is-shell/01-basics/examples/01-hello.sh

# 输出：
# Hello, World!
# 欢迎学习 Shell 脚本！
```

搞定了。接下来按顺序学 `01-foundations` → `02-environments` → `03-core-syntax` → ...

---

## 推荐编辑器

| 编辑器 | 推荐理由 |
|--------|---------|
| **VS Code**（首选） | 免费、插件丰富、内置终端 |
| Sublime Text | 轻量快速，启动秒开 |
| Notepad++ | Windows 原生，适合快速编辑 |

**VS Code 必装插件：**

| 插件 | 作用 |
|------|------|
| Shell Format | 自动格式化脚本 |
| ShellCheck | 实时检查语法错误 |
| Bash IDE | 智能补全和提示 |

安装方法：VS Code 左侧扩展图标 → 搜索插件名 → 安装

---

## 几点学习心得

以下是我自己学下来觉得有用的几点，仅供参考：

1. 每天 30 分钟就够 — 少量多次比突击有效
2. 一定要自己敲代码 — 复制粘贴等于没学
3. 从解决自己的问题开始 — 比如批量改文件名、自动备份，动力会更足
4. 遇到卡点先搜索 — 大多数问题前人已经踩过

---

## 遇到问题？

先试试这几步：

1. 环境安装问题 → 看各方案的「验证」步骤
2. 脚本报错 → 检查是不是在 Windows 下用了 Linux 路径
3. 还是搞不定 → 在仓库提 Issue，我会尽量回复

> 我也是边学边整理的，有些问题可能也不确定，欢迎大家一起讨论。
