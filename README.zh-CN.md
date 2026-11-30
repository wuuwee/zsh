[English](README.md) | 简体中文

# zsh

强大而不失品味的 zsh 配置。

## 依赖

### Arch

```sh
paru -S zsh neovim eza bat fd fzf zoxide starship ripgrep
```

### Ubuntu

```sh
sudo apt install zsh neovim eza bat fd-find fzf ripgrep
# zoxide 和 starship 需单独安装
curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
curl -sS https://starship.rs/install.sh | sh
# Ubuntu 下 bat 和 fd 的可执行名不同 —— 建立软链接保持一致
ln -s $(which batcat) ~/.local/bin/bat
ln -s $(which fdfind) ~/.local/bin/fd
```

### macOS

```sh
brew install zsh neovim eza bat fd fzf zoxide starship ripgrep
```

## 安装步骤

**1. 克隆仓库**

```sh
git clone https://github.com/wuuwee/zsh ~/.config/zsh
```

**2. 让 zsh 指向配置目录**

在 `/etc/zsh/zshenv` 中加入：

```sh
if [[ -z "$XDG_CONFIG_HOME" ]]
then
    export XDG_CONFIG_HOME="$HOME/.config"
fi

if [[ -d "$XDG_CONFIG_HOME/zsh" ]]
then
    export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
fi
```

**3. 将 zsh 设为默认 shell**

```sh
chsh -s $(which zsh)
```

**4. 创建所需目录**

```sh
mkdir -p ~/.local/state/zsh   # 历史记录
mkdir -p ~/.cache/zsh         # 补全缓存
```

**5. 启动新 shell**

插件会在首次启动时由内置插件管理器自动安装。

## 插件

不依赖第三方插件管理器，插件在首次启动时克隆到 `$ZDOTDIR/plugins/`。

| 插件 | 用途 |
|------|------|
| [fast-syntax-highlighting](https://github.com/zdharma-continuum/fast-syntax-highlighting) | 语法高亮 |
| [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) | Fish 风格的行内建议 |
| [zsh-transient-prompt](https://github.com/olets/zsh-transient-prompt) | 瞬态提示符（见下文说明） |

更新所有插件：

```sh
zplugin-update
```

## 键绑定

### 搜索与导航（fzf）

| 按键 | 作用 |
|------|------|
| `Ctrl+R` | 模糊搜索历史命令 |
| `Ctrl+T` | 模糊搜索文件（含隐藏文件）并插入路径（fzf + fd） |
| `Ctrl+F` | 模糊搜索文件（不含隐藏文件）并插入路径（fzf + fd） |
| `Alt+C` | 模糊搜索目录并 `cd` 进入 |
| `**` + `Tab` | 路径/参数的 fzf 补全，例如 `nvim **<Tab>`、`kill **<Tab>` |
| `↑` / `↓` | 按已输入内容（从行首开始）过滤历史；行为空时逐条翻阅历史 |

### 行编辑

输入命令时即可使用，无需切换模式。

| 按键 | 作用 |
|------|------|
| `Ctrl+A` / `Ctrl+E` | 跳到行首 / 行尾 |
| `Ctrl+→` / `Ctrl+←` | 向前 / 向后移动一个词 |
| `Ctrl+W` | 删除光标前的一个词 |
| `Ctrl+K` | 删除光标到行尾 |
| `Ctrl+Y` | 粘贴最近一次 `Ctrl+W` / `Ctrl+K` 删除的内容 |
| `Ctrl+U` | 删除整行 |
| `Ctrl+_` | 撤销 |
| `Ctrl+P` / `Ctrl+N` | 上一条 / 下一条历史 |
| `Ctrl+L` | 清屏 |
| `Ctrl+D` | 列出补全（空行时退出 shell） |
| `Ctrl+V` | 按字面插入下一个按键（例如真实的 Tab） |

### 自动建议

| 按键 | 作用 |
|------|------|
| `→` 或 `Ctrl+E` | 接受整条建议 |
| `Ctrl+→` | 仅接受建议中的下一个词 |
| `Ctrl+\` | 开关自动建议（录屏时很方便） |

### 瞬态提示符（zsh-transient-prompt）

已执行的命令行会折叠为单个 `❯`（随命令成败显示绿色/红色），只有当前正在输入的命令才显示完整提示符（目录、git 状态、语言版本等）。上下滚动终端输出时一目了然，不受历史提示符干扰。

## 别名

| 别名 | 展开为 |
|------|--------|
| `ls` | `eza --icons auto` |
| `ll` | `eza -lh --icons --git`（含 git 状态的详细列表） |
| `la` | `eza -lah --icons auto --git`（详细列表，含隐藏文件） |
| `tree` | `eza --tree --icons auto` |
| `cat` | `bat` |
| `grep` | `grep --color=auto` |
| `diff` | `diff --color=auto` |
| `df` | `df -h` |
| `vim` | `nvim` |
| `-` | `cd -`（跳回上一个目录） |
| `lf` | `lf` 文件管理器 —— 退出时 shell 跟随进入最后所在目录 |
| `glog` | `git log`（一屏内直接输出不分页） |
| `gadog` | `git log --all --decorate --oneline --graph` |
| `dotfiles` | 针对 `~/.dotfiles` 裸仓库的 `git` |
| `night` / `day` | 启动 / 关闭 `gammastep` 夜间滤光 |
| `stream` | 用 mpv 全屏显示 `/dev/video4` 采集设备 |

直接输入目录路径即可进入（`AUTOCD`），例如 `..` 或 `~/Projects`。

## 用 z（zoxide）跳转目录

[zoxide](https://github.com/ajeetdsouza/zoxide) 会记住你 `cd` 过的每个目录，并按使用频率和最近程度排序。`z` 只需几个字母就能从任意位置跳到最匹配的目录。

| 命令 | 作用 |
|------|------|
| `z proj` | 跳到匹配 `proj` 的最优目录（如 `~/Projects`） |
| `z con qt` | 多个关键字按顺序匹配：如 `~/.config/qtile` |
| `z ..` / `z ~/path` | 普通路径也可以，等同 `cd` |
| `z -` | 返回上一个目录 |
| `z` | 回到家目录 |
| `zi` / `zi proj` | 用 fzf 交互式地从全部（或匹配的）目录中选择 |
| `z proj<Space><Tab>` | 输入时打开匹配项的 fzf 选择器 |
| `z <Tab>` | 当前目录下普通的目录补全 |

实用补充：

```sh
zoxide query -ls proj   # 列出匹配项及其评分
zoxide remove ~/old/dir # 忘记某个目录
zoxide edit             # 交互式调整/删除条目
```

`z` 只认识安装 zoxide 之后访问过的目录，所以越用越好用。最后一个关键字必须匹配路径的*最后*一段：`z qt` 能找到 `~/.config/qtile`，但 `z config` 跳不过去。

## Starship 配置

配置文件位于仓库中的 [`starship.toml`](./starship.toml)，通过 `.zshenv` 中的 `STARSHIP_CONFIG` 自动加载。终端需要安装 [Nerd Font](https://www.nerdfonts.com)。
