#!/usr/bin/env bash
# Запускает setwp.sh через Hyprland, чтобы процесс не умер вместе с quickshell.
S="$HOME/.config/hypr/scripts/setwp.sh"
F="$1"
  # новый Lua-синтаксис Hyprland
  hyprctl dispatch "hl.dsp.exec_cmd([[bash '$S' '$F']])"
