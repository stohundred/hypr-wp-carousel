#!/usr/bin/env bash
# Автозапуск: ставит последние выбранные обои.
f=$(cat ~/.cache/wp-current 2>/dev/null)
[ -f "$f" ] || exit
case "${f,,}" in
  *.mp4|*.webm|*.mkv|*.mov) exec mpvpaper -o "no-audio --loop-file" "*" "$f" ;;
  *) exec swaybg -i "$f" -m fill ;;
esac
