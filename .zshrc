# 强大而精简的 zsh 配置
# 作者：Radley E. Sidwell-Lewis
# GitHub：https://www.github.com/radleylewis/zsh
#
# 使用：
#   插件：       fast-syntax-highlighting、zsh-autosuggestions、
#                zsh-transient-prompt
#   提示符：     starship
#   目录跳转：   zoxide、fzf、fd
#   命令行工具： eza、bat、nvim、ripgrep

# =========================================================
# 历史记录
# =========================================================

HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=100000
SAVEHIST=100000

setopt SHARE_HISTORY         # 各会话实时共享历史（隐含追加写入，无需 APPEND_HISTORY）
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS
setopt HIST_VERIFY           # 先展示 !!/!$ 的展开结果供确认，而不是立即执行
setopt HIST_REDUCE_BLANKS    # 保存前去除多余空白
setopt EXTENDED_HISTORY      # 记录时间戳和执行时长（参见：history -i）

# =========================================================
# Shell 行为
# =========================================================

setopt AUTOCD
setopt NOBEEP
setopt NUMERIC_GLOB_SORT     # file10 排在 file9 之后，而不是 file1 之后

# GPG pinentry 需要当前 tty（仅交互式 shell 需要，故放在这里而非 .zshenv）
export GPG_TTY=$TTY

# =========================================================
# 补全
# =========================================================

# 加载补全系统
autoload -Uz compinit

# 使用缓存的元数据文件初始化补全
# （目录必须存在，否则永远不会写入缓存，compinit 每次启动都要重新扫描）
[[ -d "$XDG_CACHE_HOME/zsh" ]] || mkdir -p "$XDG_CACHE_HOME/zsh"
compinit -d "$XDG_CACHE_HOME/zsh/zcompdump"

# 让补全包含点文件，无需输入开头的 "."
_comp_options+=(globdots)

# 启用交互式补全菜单选择
zstyle ':completion:*' menu select

# 补全不区分大小写
# 例如："doc" 可以补全为 "Documents"
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'  # 小写输入同时匹配大写和小写

# 补全列表按 ls 的方式着色（未设置 LS_COLORS 时回退到 zsh 默认颜色）
zstyle ':completion:*' list-colors "${(@s.:.)LS_COLORS}"

# =========================================================
# 智能目录跳转
# =========================================================

# （lf 自己会读取 ~/.config/lf/icons，因此无需导出 LF_ICONS）

# 初始化 zoxide（必须放在 compinit 之后，它的 `z` 补全才能注册）
eval "$(zoxide init zsh)"

# =========================================================
# 模糊搜索
# =========================================================

# macOS / Homebrew（Apple Silicon）
if [[ -f /opt/homebrew/opt/fzf/shell/key-bindings.zsh ]]; then
  source /opt/homebrew/opt/fzf/shell/key-bindings.zsh
  source /opt/homebrew/opt/fzf/shell/completion.zsh
fi

# macOS / Homebrew（Intel）
if [[ -f /usr/local/opt/fzf/shell/key-bindings.zsh ]]; then
  source /usr/local/opt/fzf/shell/key-bindings.zsh
  source /usr/local/opt/fzf/shell/completion.zsh
fi

# Arch
if [[ -f /usr/share/fzf/key-bindings.zsh ]]; then
  source /usr/share/fzf/key-bindings.zsh
  source /usr/share/fzf/completion.zsh
fi

# Ubuntu
if [[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ]]; then
  source /usr/share/doc/fzf/examples/key-bindings.zsh
  source /usr/share/doc/fzf/examples/completion.zsh
fi

# 本地 git 克隆的 fzf
if [[ -f "$HOME/.fzf/shell/key-bindings.zsh" ]]; then
  source "$HOME/.fzf/shell/key-bindings.zsh"
  source "$HOME/.fzf/shell/completion.zsh"
fi

# =========================================================
# 模块化配置文件
# =========================================================

# 提示符/主题（放在插件之前：先让 starship 设置好 PROMPT，
# zsh-transient-prompt 才能在加载时捕获它，fsh 也才能正确包装其 widget）
source "$ZDOTDIR/prompt.zsh"

# fzf 配置
source "$ZDOTDIR/fzf.zsh"

# 别名
source "$ZDOTDIR/aliases.zsh"

# 插件与插件管理器
source "$ZDOTDIR/plugins.zsh"

# 自定义键绑定（放在插件之后，插件的 widget 此时已定义）
source "$ZDOTDIR/bindings.zsh"


# =========================================================
# 用户自定义配置
# =========================================================

if [[ -f "$ZDOTDIR/local.zsh" ]]; then
  source "$ZDOTDIR/local.zsh"
fi

# mise
eval "$(mise activate zsh)"
