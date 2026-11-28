#!/usr/bin/env bash
f="$1"
echo "$f" > ~/.cache/wp-current
thumbs="$HOME/.cache/wp-thumbs"
mkdir -p "$thumbs"
img="$f"
vid=""
case "${f,,}" in
  *.mp4|*.webm|*.mkv|*.mov)
    # grab a frame for wal and the preview
    img="$thumbs/$(basename "$f").jpg"
    [ -f "$img" ] || ffmpeg -y -loglevel error -ss 1 -i "$f" -frames:v 1 -q:v 2 "$img"
    vid=1 ;;
esac

# -s: dont spam escape codes into terminals (this caused the dunst garbage)
wal -n -s -e -q -i "$img"
python3 ~/.config/hypr/scripts/border.py

oldbg=$(pgrep -x swaybg)
oldmpv=$(pgrep -x mpvpaper)
if [ -n "$vid" ]; then
  setsid -f mpvpaper -o "no-audio --loop-file" "*" "$f"
else
  setsid -f swaybg -i "$f" -m fill
fi
# start the new one first, kill the old after, no black flash
sleep 0.5
[ -n "$oldbg" ] && kill $oldbg
[ -n "$oldmpv" ] && kill $oldmpv

pkill -SIGUSR1 kitty
hyprctl reload
