# Wayland socket 自愈
# WSLg 默认给所有会话注入 WAYLAND_DISPLAY=wayland-0,
# 但本机实际桌面是niri 会话(tty7),socket 为 wayland-1,wayland-0 并不存在。
# 指向不存在的 socket 时,GTK 应用(如 Ghostty)会静默回退到 XWayland,
# 而 XWayland 的 DRI3 缓冲区分配在此环境会失败(BadMatch),
# 导致 EGL 初始化失败、启动缓慢。
# 这里检测到 socket 失效时自动切换到实际存在的 socket。
if [ -n "$XDG_RUNTIME_DIR" ] && [ -n "$WAYLAND_DISPLAY" ] \
   && [ ! -S "$XDG_RUNTIME_DIR/$WAYLAND_DISPLAY" ]; then
    # (N): zsh 空匹配限定符,无 socket 时不报 "no matches found";-S 过滤掉同名普通文件
    for sock in "$XDG_RUNTIME_DIR"/wayland-*(N); do
        [ -S "$sock" ] || continue
        WAYLAND_DISPLAY=${sock##*/}
        export WAYLAND_DISPLAY
        break
    done
fi
