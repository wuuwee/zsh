# ~/.config/zsh/.zshenv

# ---------- XDG 基础目录 ----------
# 统一管理配置/缓存/数据/状态目录
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

# ---------- 编辑器 ----------
# git、crontab 等使用的默认编辑器
export EDITOR="nano"
export VISUAL="nano"

# ---------- 分页器 ----------
# col -bx 去除 man 输出的退格格式；MANROFFOPT=-c 避免 bat 无法解析的 ANSI 转义序列
if command -v bat >/dev/null 2>&1; then
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
  export MANROFFOPT="-c"
elif command -v batcat >/dev/null 2>&1; then
  export MANPAGER="sh -c 'col -bx | batcat -l man -p'"
  export MANROFFOPT="-c"
fi

# ---------- Starship ----------
export STARSHIP_CONFIG="$ZDOTDIR/starship.toml"
# export STARSHIP_CONFIG="$XDG_CONFIG_HOME/starship/starship.toml"

# ---------- PATH ----------
# 保持 PATH 条目唯一（否则嵌套 shell 会重复前置同样的条目）
typeset -U path PATH

# 个人二进制文件/脚本
export PATH="$HOME/.local/bin:$PATH"
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"
