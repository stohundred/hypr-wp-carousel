# hypr-wp-carousel

Карусель выбора обоев для Hyprland на Quickshell, как в Material-ришках.

- Карусель с карточками, открывается на текущих обоях
- Картинки (`jpg/png/webp`) ставятся через `swaybg`
- Видео (`mp4/webm/mkv/mov`) ставятся через `mpvpaper` без звука, с зацикливанием
- Палитра `pywal` из обоев (для видео берётся кадр с 1-й секунды)
- Рамка окон красится двумя самыми контрастными цветами палитры
- Работает и на `hyprland.conf`, и на новом `hyprland.lua`

## Зависимости

`quickshell`, `swaybg`, `mpvpaper`, `python-pywal`, `ffmpeg`, `python3`.

Arch: `sudo pacman -S swaybg ffmpeg python-pywal`, остальное из AUR.

## Установка

```bash
git clone https://github.com/stohundred/hypr-wp-carousel
cd hypr-wp-carousel
./install.sh /путь/к/папке/с/обоями   # по умолчанию ~/Pictures/Wallpapers
```

Установщик копирует скрипты в `~/.config/hypr/scripts`, QML в `~/.config/quickshell/wp` и печатает строки для конфига Hyprland. Сам конфиг он не правит.

Fish: установщик на bash, запускай `./install.sh` как обычно, он сам берёт нужный интерпретатор.

## Управление

Стрелки или клик по боковой карточке листают, Enter или клик по центральной применяет, Esc или клик мимо закрывает.

## Частые проблемы

- **Мусор `4;0;#...` в уведомлении dunst.** Не добавляй `wal -R` и `cat ~/.cache/wal/sequences` в `config.fish`. Цвета kitty берутся из `colors-kitty.conf`.
- **Пропала прозрачность kitty.** Поставь `background_opacity` после `include colors-kitty.conf`.
- **Видео не ставится из карусели.** Процесс должен запускаться через Hyprland, а не как потомок quickshell. Это делает `wp-launch.sh`.
- **На дефолтной обоине Hyprland.** Фон никто не рисует: проверь `pgrep -a swaybg; pgrep -a mpvpaper` и что нет других демонов обоев.
- Пути с одинарной кавычкой `'` в имени файла не поддерживаются.

## Статус

Проверено на Arch, Hyprland с Lua-конфигом и kitty. Ветка с классическим `hyprland.conf` написана по документации и вживую не гонялась, если сломается, открывай issue.
