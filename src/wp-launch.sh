#!/usr/bin/env bash
# Запускает setwp.sh через Hyprland, чтобы процесс не умер вместе с quickshell.
S="$HOME/.config/hypr/scripts/setwp.sh"
F="$1"
if [ -f "$HOME/.config/hypr/hyprland.lua" ]; then
  # новый Lua-синтаксис Hyprland
  hyprctl dispatch "hl.dsp.exec_cmd([[bash '$S' '$F']])"
else
  # классический hyprland.conf
  hyprctl dispatch exec "bash '$S' '$F'"
fi
