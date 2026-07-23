# Shell 工具推荐

> 提升命令行效率的实用工具。

---

## 终端增强

| 工具 | 功能 | 安装 |
|------|------|------|
| [fzf](https://github.com/junegunn/fzf) | 模糊搜索文件、历史命令 | `git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf && ~/.fzf/install` |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | 更快的 grep | `sudo apt install ripgrep` |
| [fd](https://github.com/sharkdp/fd) | 更友好的 find | `sudo apt install fd-find` |
| [bat](https://github.com/sharkdp/bat) | 增强版 cat（语法高亮） | `sudo apt install bat` |
| [exa](https://github.com/ogham/exa) | 增强版 ls（颜色、图标） | `sudo apt install exa` |
| [zoxide](https://github.com/ajeetdsouza/zoxide) | 智能 cd（记住常用目录） | `curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh \| sh` |
| [lsd](https://github.com/lsd-rs/lsd) | 增强版 ls（图标、树形） | [GitHub Releases](https://github.com/lsd-rs/lsd/releases) |
| [delta](https://github.com/dandavison/delta) | 美化 git diff | `sudo apt install git-delta` |

---

## 脚本工具

| 工具 | 功能 | 安装 |
|------|------|------|
| [ShellCheck](https://www.shellcheck.net/) | Shell 脚本静态检查 | `sudo apt install shellcheck` |
| [shfmt](https://github.com/mvdan/sh) | Shell 脚本格式化 | [GitHub Releases](https://github.com/mvdan/sh/releases) |
| [nvm](https://github.com/nvm-sh/nvm) | Node.js 版本管理 | `curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh \| bash` |
| [pyenv](https://github.com/pyenv/pyenv) | Python 版本管理 | `curl https://pyenv.run \| bash` |

---

## Git 增强

| 工具 | 功能 | 安装 |
|------|------|------|
| [tig](https://github.com/jonas/tig) | Git 的终端 UI | `sudo apt install tig` |
| [lazygit](https://github.com/jesseduffield/lazygit) | Git 的交互式 UI | [GitHub Releases](https://github.com/jesseduffield/lazygit/releases) |
| [git-delta](https://github.com/dandavison/delta) | 美化 diff 和 blame | `sudo apt install git-delta` |

---

## 系统监控

| 工具 | 功能 | 安装 |
|------|------|------|
| [htop](https://htop.dev/) | 增强版 top | `sudo apt install htop` |
| [btop](https://github.com/aristocratos/btop) | 美观的系统监控 | `sudo apt install btop` |
| [ncdu](https://dev.yorhel.nl/ncdu) | 磁盘空间分析 | `sudo apt install ncdu` |
| [glow](https://github.com/charmbracelet/glow) | 终端内渲染 Markdown | `sudo apt install glow` |

---

## 推荐组合

**入门配置（最省事）：**
```bash
sudo apt install htop tmux tree
```

**进阶配置（效率翻倍）：**
```bash
# fzf + ripgrep + bat + fd
git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
~/.fzf/install
sudo apt install ripgrep fd-find bat
```

**完整配置（开发者标配）：**
```bash
# 上面的全部加上
sudo apt install htop btop ncdu tig git-delta
```
