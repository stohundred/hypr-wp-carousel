#!/usr/bin/env bash
# Использование: ./install.sh [папка_с_обоями]
set -e
WPDIR="${1:-$HOME/Pictures/Wallpapers}"
WPDIR="${WPDIR%/}"
HERE="$(cd "$(dirname "$0")" && pwd)"
SC="$HOME/.config/hypr/scripts"
QS="$HOME/.config/quickshell/wp"

echo "Папка с обоями: $WPDIR"

missing=()
for c in quickshell swaybg mpvpaper wal ffmpeg python3 hyprctl; do
  command -v "$c" >/dev/null || missing+=("$c")
done
if [ ${#missing[@]} -gt 0 ]; then
  echo "Не хватает: ${missing[*]}"
  echo "Arch: sudo pacman -S swaybg ffmpeg python-pywal   (quickshell и mpvpaper обычно из AUR)"
  exit 1
fi

mkdir -p "$SC" "$QS" "$WPDIR" "$HOME/.cache"

for f in setwp.sh wp-launch.sh wp-restore.sh wp-open.sh border.py; do
  sed -e "s#@WPDIR@#$WPDIR#g" -e "s#@HOME@#$HOME#g" "$HERE/src/$f" > "$SC/$f"
done
sed -e "s#@WPDIR@#$WPDIR#g" -e "s#@HOME@#$HOME#g" "$HERE/src/shell.qml" > "$QS/shell.qml"
chmod +x "$SC"/*.sh

echo
echo "Файлы установлены. Осталось добавить в конфиг Hyprland (я его сам не трогаю)."
echo
if [ -f "$HOME/.config/hypr/hyprland.lua" ]; then
cat << EOT
=== hyprland.lua ===
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("$SC/wp-open.sh"))
hl.exec_cmd("$SC/wp-restore.sh")

-- рамки окон от обоев, перед блоком general:
local ok, wc = pcall(dofile, os.getenv("HOME") .. "/.cache/wal/hypr-border.lua")
local act = ok and wc.active or {"rgba(202224ee)", "rgba(A7A3A4ee)"}
-- и в настройках: active_border = { colors = act, angle = 0 },
EOT
else
cat << EOT
=== hyprland.conf ===
bind = SUPER, W, exec, $SC/wp-open.sh
exec-once = $SC/wp-restore.sh

# рамки окон от обоев (файл появится после первого выбора обоев):
source = ~/.cache/wal/hypr-border.conf
general {
    col.active_border = \$wp_border1 \$wp_border2 45deg
}
EOT
fi
cat << EOT

=== kitty.conf (в самый конец, иначе colors перебьёт прозрачность) ===
include ~/.cache/wal/colors-kitty.conf
background_opacity 0.8

Не держи в автозапуске другие демоны обоев (hyprpaper, swww, старый mpvpaper).
Готово. Проверка: $SC/wp-open.sh
EOT
