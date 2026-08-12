#!/usr/bin/env sh
# Statusline segment: prints a [KEN] badge while always-on mode is active.
# Active = the opt-out file does not exist (mirrors hooks/always-on.sh).
# Call this from the statusLine command in settings.json, e.g.:
#   ken=$(sh "/path/to/kenthompson/hooks/kenthompson-statusline.sh" 2>/dev/null)
# Prints nothing (exit 0) when opted out, so composing scripts can test -n.

claude_dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
[ -f "$claude_dir/.kenthompson-off" ] && exit 0

# 114 = phosphor green, the Bell Labs terminal nod.
printf '\033[38;5;114m[KEN]\033[0m'
