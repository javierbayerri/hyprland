#!/bin/bash

WALLPAPER=$(cat "$HOME/.cache/current_wallpaper.txt")

if [ ! -f "$WALLPAPER" ]; then
    exit 1
fi

# Apply wallpaper to DP-1 if needed
if ! hyprctl hyprpaper listactive | grep -F "DP-1" | grep -Fq "$WALLPAPER"; then
    hyprctl hyprpaper wallpaper "DP-1,$WALLPAPER"
fi

# Apply wallpaper to DP-2 if needed
if ! hyprctl hyprpaper listactive | grep -F "DP-2" | grep -Fq "$WALLPAPER"; then
    hyprctl hyprpaper wallpaper "DP-2,$WALLPAPER"
fi

