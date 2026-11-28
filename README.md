# hypr-wp-carousel

A wallpaper picker carousel for Hyprland, built with Quickshell.

Press a keybind, scroll through your wallpapers as big cards, hit Enter. The wallpaper changes instantly with no relogin, and your colors follow it.

## Features

- Carousel UI that opens on your current wallpaper
- Images (`jpg`, `png`, `webp`) are set with `swaybg`
- Videos (`mp4`, `webm`, `mkv`, `mov`) are set with `mpvpaper`, muted and looped
- `pywal` palette generated from the wallpaper (for videos, a frame from the first second is used)
- Window borders colored with the two most contrasting colors of the palette
- Works with both the new Lua config (`hyprland.lua`) and the classic `hyprland.conf`

## Dependencies

`quickshell`, `swaybg`, `mpvpaper`, `python-pywal`, `ffmpeg`, `python3`

On Arch: `sudo pacman -S swaybg ffmpeg python-pywal`, the rest from the AUR.

## Install

```bash
git clone https://github.com/stohundred/hypr-wp-carousel
cd hypr-wp-carousel
./install.sh /path/to/your/wallpapers   # default: ~/Pictures/Wallpapers
```

The installer copies the scripts to `~/.config/hypr/scripts`, the QML to `~/.config/quickshell/wp`, and prints the lines to add to your Hyprland config. It does not edit your config.

If you use fish, just run `./install.sh` as usual, it has a bash shebang.

Do not keep other wallpaper daemons (hyprpaper, swww, an old mpvpaper) in your autostart, they will draw over or under the carousel.

## Controls

| Key / action | Result |
| --- | --- |
| Left / Right, click a side card | Browse |
| Enter, click the center card | Apply |
| Esc, click outside | Close |

## Troubleshooting

- **Garbage like `4;0;#...` in a dunst notification.** Remove `wal -R` and `cat ~/.cache/wal/sequences` from your `config.fish`. Kitty colors come from `colors-kitty.conf`, the installer prints the line to add.
- **Kitty lost its transparency.** Put `background_opacity` after the `include colors-kitty.conf` line, the later one wins.
- **Video wallpaper does not stick when picked from the carousel.** The script must be launched through Hyprland, not as a child of quickshell. This is what `wp-launch.sh` does.
- **You see the default Hyprland wallpaper.** Nothing is drawing the background. Check `pgrep -a swaybg; pgrep -a mpvpaper`.
- File names containing a single quote are not supported.

## Status

Tested on Arch with Hyprland using the Lua config, and kitty. The `hyprland.conf` branch is written from the docs and has not been tested on a real setup, so please open an issue if it breaks.

## License

MIT
