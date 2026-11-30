# =========================================================
# Keybindings
# =========================================================
# Note: this file is sourced AFTER plugins.zsh so that plugin
# widgets (e.g. autosuggest-toggle, fzf-history-widget) exist.

# Ctrl+Right -> move forward one word (^[[1;5C is the terminal escape code)
bindkey '^[[1;5C' forward-word

# Ctrl+Left -> move backward one word (^[[1;5D is the terminal escape code)
bindkey '^[[1;5D' backward-word

# Ctrl+F -> fzf file picker (no hidden files)
bindkey '^F' _fzf_file_no_hidden

# Ctrl+\ -> toggle autosuggestions (useful for screen recordings)
bindkey '^\' autosuggest-toggle

# Ctrl+R -> fzf history search
# Up/Down -> prefix history search when the line is non-empty,
# otherwise step through history line by line
if zle -l | grep -q fzf-history-widget; then
  bindkey '^R' fzf-history-widget
fi
# Up/Down -> prefix history search (closest builtin to the removed
# history-substring-search plugin; with an empty line it just steps
# through history)
bindkey '^[[A' history-beginning-search-backward
bindkey '^[[B' history-beginning-search-forward
