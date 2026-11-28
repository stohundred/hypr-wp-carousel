# hypr-wp-carousel


https://github.com/user-attachments/assets/9147fceb-a2bb-4901-99f3-0fa2826f1b0b


Wallpaper picker carousel for Hyprland, made with Quickshell. Bind a key, scroll through cards, press Enter. No relogin, colors follow the wallpaper.

- images via `swaybg`, videos (`mp4/webm/mkv/mov`) via `mpvpaper` (muted, looped)
- opens on the wallpaper you currently have
- `pywal` palette from the wallpaper (first-second frame for videos)
- window borders use the two most contrasting palette colors
- works with `hyprland.lua` and the old `hyprland.conf`

## Deps

`quickshell`, `swaybg`, `mpvpaper`, `python-pywal`, `ffmpeg`, `python3`

Arch: `sudo pacman -S swaybg ffmpeg python-pywal`, the rest is in the AUR.

## Install

```bash
git clone https://github.com/stohundred/hypr-wp-carousel
cd hypr-wp-carousel
./install.sh /path/to/wallpapers   # default ~/Pictures/Wallpapers
```

Copies scripts to `~/.config/hypr/scripts`, the QML to `~/.config/quickshell/wp`, and prints what to add to your hyprland config. It does not edit your config. Works fine from fish.

## Keys

Left/Right or click a side card to browse, Enter or click the center card to apply, Esc or click outside to close.

## Problems

- **`4;0;#...` garbage in a dunst notification**: remove `wal -R` / `cat ~/.cache/wal/sequences` from `config.fish`.
- **kitty lost transparency**: put `background_opacity` after the `include colors-kitty.conf` line, last one wins.
- **video wallpaper dies after picking**: the script has to be started by hyprland, not by quickshell. `wp-launch.sh` does that.
- **default hyprland wallpaper showing**: nothing is drawing the background, check `pgrep -a swaybg; pgrep -a mpvpaper`.
- single quotes in file names will break things.

Tested on Arch, Hyprland with the Lua config, kitty. The `hyprland.conf` branch is untested, open an issue if it breaks.

MIT
