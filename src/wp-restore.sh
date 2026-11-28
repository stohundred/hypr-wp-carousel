#!/usr/bin/env bash
# autostart: put the last wallpaper back
f=$(cat ~/.cache/wp-current 2>/dev/null)
[ -f "$f" ] || exit
case "${f,,}" in
  *.mp4|*.webm|*.mkv|*.mov) exec mpvpaper -o "no-audio --loop-file" "*" "$f" ;;
  *) exec swaybg -i "$f" -m fill ;;
esac
