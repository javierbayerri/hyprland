#!/usr/bin/env bash

WALLPAPER_DIR="$HOME/wallpapers"

# SETTINGS
THUMB_SIZE=180
COLUMNS=3
LINES=3

# SELECT CATEGORY (DYNAMIC)
CATEGORY=$(find "$WALLPAPER_DIR" -mindepth 1 -maxdepth 1 -type d \
    -printf '%f\n' \
    | sort \
    | rofi -dmenu -i -p "󰉋 Category")

[ -z "$CATEGORY" ] && exit 0

CATEGORY_DIR="$WALLPAPER_DIR/$CATEGORY"

# SELECT WALLPAPER
SELECTED=$(find "$CATEGORY_DIR" -maxdepth 1 -type f \
    \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' -o -iname '*.gif' \) \
    | sort \
    | while read -r img; do
        echo -en "$(basename "$img")\0icon\x1f$img\n"
    done \
    | rofi -dmenu \
        -i \
        -show-icons \
        -theme-str "
            window {
                width: 1100px;
		height: 545px;
                border: 0px;
            }
            mainbox {
                children: [listview];
		spacing: 10px;
            }
            listview {
                columns: 3;
                lines: 2;
                spacing: 20px;
                fixed-height: false;
                scrollbar: false;
            }
            element {
                padding: 20px;
                spacing: 20px;
                orientation: vertical;
                horizontal-align: 0.5;
                vertical-align: 0.5;
            }
            element-icon {
                size: ${THUMB_SIZE}px;
                horizontal-align: 0.5;
                vertical-align: 0.5;
            }
            element-text {
                enabled: false;
            }
            inputbar {
                enabled: false;
            }
            sidebar {
                enabled: false;
            }
        ")

[ -z "$SELECTED" ] && exit 0

WALLPAPER="$CATEGORY_DIR/$SELECTED"

# SAVE CURRENT WALLPAPER
echo "$WALLPAPER" > "$HOME/.cache/current_wallpaper.txt"

# APPLY TO BOTH MONITORS
hyprctl hyprpaper wallpaper "DP-1,$WALLPAPER,cover"
hyprctl hyprpaper wallpaper "DP-2,$WALLPAPER,cover"

