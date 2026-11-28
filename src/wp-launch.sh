#!/usr/bin/env bash
# run setwp through hyprland, otherwise mpvpaper dies with quickshell
S="$HOME/.config/hypr/scripts/setwp.sh"
F="$1"
if [ -f "$HOME/.config/hypr/hyprland.lua" ]; then
  hyprctl dispatch "hl.dsp.exec_cmd([[bash '$S' '$F']])"
else
  # old conf syntax, untested
  hyprctl dispatch exec "bash '$S' '$F'"
fi
