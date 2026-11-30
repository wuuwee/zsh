# =========================================================
# 键绑定
# =========================================================
# 注意：本文件在 plugins.zsh 之后加载，插件定义的
# widget（如 autosuggest-toggle、fzf-history-widget）此时才存在。

# Ctrl+右方向键 -> 向前移动一个词（^[[1;5C 是终端转义码）
bindkey '^[[1;5C' forward-word

# Ctrl+左方向键 -> 向后移动一个词（^[[1;5D 是终端转义码）
bindkey '^[[1;5D' backward-word

# Ctrl+F -> fzf 文件选择器（不含隐藏文件）
bindkey '^F' _fzf_file_no_hidden

# Ctrl+\ -> 开关自动建议（录屏时有用）
bindkey '^\' autosuggest-toggle

# Ctrl+R -> fzf 历史搜索
# 上/下方向键 -> 行非空时按前缀搜索历史，行为空时逐条翻阅历史
if zle -l | grep -q fzf-history-widget; then
  bindkey '^R' fzf-history-widget
fi
# 上/下方向键 -> 按前缀搜索历史（最接近已移除的 history-substring-search
# 插件的内置替代；输入行为空时仅逐条翻阅历史）
bindkey '^[[A' history-beginning-search-backward
bindkey '^[[B' history-beginning-search-forward
