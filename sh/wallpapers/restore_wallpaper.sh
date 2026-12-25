#!/bin/bash

WALLPAPER_FILE="$HOME/.cache/current_wallpaper.txt"

if [[ -f "$WALLPAPER_FILE" ]]; then
    WALLPAPER=$(cat "$WALLPAPER_FILE")

    if [[ -f "$WALLPAPER" ]]; then
        hyprctl hyprpaper wallpaper "DP-1,$WALLPAPER"
	hyprctl hyprpaper wallpaper "DP-2,$WALLPAPER"
    fi
fi

