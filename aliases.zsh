# 更好的 ls
alias ls='eza --icons auto'

# 详细列表
alias ll='eza -lh --icons --git'

# 详细列表（含隐藏文件）
alias la='eza -lah --icons auto --git'

# 树状视图
alias tree='eza --tree --icons auto'

# eza 复用 ls 的补全（避免单独定义补全函数）
compdef eza=ls

# 更好的 cat
alias cat='bat'

# =========================================================
# 夜间滤光
# =========================================================

alias night='gammastep -O 2500 &'
alias day='pkill gammastep'

# =========================================================
# 核心工具
# =========================================================

alias grep='grep --color=auto'  # 不别名到 rg：两者参数含义不同（如 rg -r 是 --replace）
alias diff='diff --color=auto'
alias df='df -h'

# =========================================================
# 目录导航
# =========================================================

alias -- -='cd -'  # -- 防止 - 被解析为选项；cd - 跳回上一个目录

lf() { # 让 zsh 跟随 lf 文件管理器的目录跳转
    local tmp dir
    tmp=$(mktemp)
    command lf -last-dir-path="$tmp" "$@"
    if [ -f "$tmp" ]; then
        dir=$(cat "$tmp")
        rm -f "$tmp"
        [ -d "$dir" ] && [ "$dir" != "$(pwd)" ] && cd "$dir"
    fi
}

# =========================================================
# 编辑器
# =========================================================

alias vim='nvim'

# =========================================================
# Git
# =========================================================

alias glog='PAGER="less -F -X" git log'                              # -F 一屏内直接输出不分页，-X 退出时不清屏
alias gadog='PAGER="less -F -X" git log --all --decorate --oneline --graph'
alias dotfiles='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'

# =========================================================
# 视频
# =========================================================

alias stream='mpv av://v4l2:/dev/video4 --fullscreen --demuxer-lavf-o=input_format=mjpeg,framerate=30 --profile=low-latency --untimed'
