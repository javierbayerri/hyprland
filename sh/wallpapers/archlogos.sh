#!/bin/bash

# Change Wallpaper Randomly
# WALLPAPER_DIRECTORY=~/wallpapers
# WALLPAPER=$(find "$WALLPAPER_DIRECTORY" -type f | shuf -n 1)
# hyprctl hyprpaper wallpaper "DP-1,$WALLPAPER,cover"
# hyprctl hyprpaper wallpaper "DP-2,$WALLPAPER,cover"

# Change Wallpaper in order

# Directory containing your wallpapers
WALLPAPER_DIR="$HOME/wallpapers/archlogos"

# State file to remember the last used wallpaper
STATE_FILE="$HOME/.cache/current_wallpaper.txt"

# Get an array of all images in the folder (sorted alphabetically)
PICS=("$WALLPAPER_DIR"/*)
TOTAL_PICS=${#PICS[@]}

# If the folder is empty, exit
if [ "$TOTAL_PICS" -eq 0 ]; then
    echo "No wallpapers found in $WALLPAPER_DIR"
    exit 1
fi

# Read the last used wallpaper from the state file
LAST_PIC=""
if [ -f "$STATE_FILE" ]; then
    LAST_PIC=$(cat "$STATE_FILE")
fi

# Find the index of the last picture
NEXT_INDEX=0
for i in "${!PICS[@]}"; do
    if [ "${PICS[$i]}" = "$LAST_PIC" ]; then
        # Calculate the next index, cycling back to 0 if at the end
        NEXT_INDEX=$(( (i + 1) % TOTAL_PICS ))
        break
    fi
done

# Select the next wallpaper
NEXT_PIC="${PICS[$NEXT_INDEX]}"

# Save the new selection to the state file
echo "$NEXT_PIC" > "$STATE_FILE"

# Apply the wallpaper using hyprpaper
hyprctl hyprpaper wallpaper "DP-1,$NEXT_PIC" 
hyprctl hyprpaper wallpaper "DP-2,$NEXT_PIC"

