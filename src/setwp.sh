#!/usr/bin/env bash
f="$1"
echo "$f" > ~/.cache/wp-current
thumbs="$HOME/.cache/wp-thumbs"
mkdir -p "$thumbs"
img="$f"
vid=""
case "${f,,}" in
  *.mp4|*.webm|*.mkv|*.mov)
    img="$thumbs/$(basename "$f").jpg"
    [ -f "$img" ] || ffmpeg -y -loglevel error -ss 1 -i "$f" -frames:v 1 -q:v 2 "$img"
    vid=1 ;;
esac

# -n не ставить обои, -s не слать escape-коды в терминалы, -e без автоперезагрузок
wal -n -s -e -q -i "$img"
python3 ~/.config/hypr/scripts/border.py

oldbg=$(pgrep -x swaybg)
oldmpv=$(pgrep -x mpvpaper)
if [ -n "$vid" ]; then
  setsid -f mpvpaper -o "no-audio --loop-file" "*" "$f"
else
  setsid -f swaybg -i "$f" -m fill
fi
sleep 0.5
[ -n "$oldbg" ] && kill $oldbg
[ -n "$oldmpv" ] && kill $oldmpv

pkill -SIGUSR1 kitty
hyprctl reload
