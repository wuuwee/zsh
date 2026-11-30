# ~/.config/zsh/prompt.zsh

# Prevent Python virtualenv from polluting the prompt
export VIRTUAL_ENV_DISABLE_PROMPT=1

FUNCNEST=100

eval "$(starship init zsh)"

# =========================================================
# Transient prompt (瞬态提示符)
# =========================================================
# 由 zsh-transient-prompt 插件实现（在 plugins.zsh 中加载，位于
# fast-syntax-highlighting 之前以便被其正确包装）。
# 完整提示符 = starship init 设置的 PROMPT（插件 source 时自动捕获）；
# 瞬态提示符 = 仅 starship 的 character 模块（❯，随命令成败变色）。
TRANSIENT_PROMPT_TRANSIENT_PROMPT='$(starship module character)'
