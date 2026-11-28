#!/usr/bin/env bash
# Делает превьюшки для видео и открывает карусель.
d="@WPDIR@"
t="$HOME/.cache/wp-thumbs"
mkdir -p "$t"
shopt -s nullglob nocaseglob
for f in "$d"/*.{mp4,webm,mkv,mov}; do
  o="$t/$(basename "$f").jpg"
  [ -f "$o" ] || ffmpeg -y -loglevel error -ss 1 -i "$f" -frames:v 1 -q:v 2 "$o"
done
exec quickshell -c wp
