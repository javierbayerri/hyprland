
#!/usr/bin/env bash

WALLPAPER_DIR="$HOME/wallpapers"
ROFI_THEME="$HOME/.config/rofi/wallpaper.rasi"

# SETTINGS
THUMB_SIZE=180
COLUMNS=3
LINES=2

# SCRIPT PATH
SCRIPT_PATH="$(readlink -f "$0")"

# ------------------------------------------------
# ROFI SCRIPT MODE
# ------------------------------------------------

if [[ "$1" == "--mode" ]]; then

    CATEGORY="$2"
    CATEGORY_DIR="$WALLPAPER_DIR/$CATEGORY"

    # ------------------------------------------------
    # WALLPAPER SELECTED
    # ------------------------------------------------

    if [[ "${ROFI_RETV:-0}" == "1" ]]; then

        # Selected filename is the third argument
        WALLPAPER_NAME="${3:-}"

        # Construct full wallpaper path
        WALLPAPER="$CATEGORY_DIR/$WALLPAPER_NAME"

        # Validate image
        if [[ -z "$WALLPAPER_NAME" || ! -f "$WALLPAPER" ]]; then
            notify-send "Wallpaper Error" "Invalid wallpaper: $WALLPAPER_NAME"
            exit 1
        fi

        # Save current wallpaper
        mkdir -p "$HOME/.cache"

        printf '%s\n' "$WALLPAPER" \
            > "$HOME/.cache/current_wallpaper.txt"

        # Apply wallpaper
        if ! hyprctl hyprpaper wallpaper "DP-1,$WALLPAPER,cover"; then
            notify-send "Wallpaper Error" "Failed to apply wallpaper to DP-1"
            exit 1
        fi

        if ! hyprctl hyprpaper wallpaper "DP-2,$WALLPAPER,cover"; then
            notify-send "Wallpaper Error" "Failed to apply wallpaper to DP-2"
            exit 1
        fi

        notify-send "Wallpaper Changed" "$(basename "$WALLPAPER")"

        exit 0
    fi

    # ------------------------------------------------
    # LIST WALLPAPERS
    # ------------------------------------------------

    while IFS= read -r -d '' img; do

        printf '%s\0icon\x1f%s\0info\x1f%s\n' \
            "$(basename "$img")" "$img" "$img"

    done < <(
        find "$CATEGORY_DIR" -maxdepth 1 -type f \
            \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \
               -o -iname '*.webp' -o -iname '*.gif' \) \
            -print0 | sort -z
    )

    exit 0
fi

# ------------------------------------------------
# CREATE DYNAMIC FOLDER MODES
# ------------------------------------------------

MODES=""
FIRST_CATEGORY=""

while IFS= read -r category; do

    [[ -z "$category" ]] && continue

    [[ -z "$FIRST_CATEGORY" ]] && FIRST_CATEGORY="$category"

    printf -v SCRIPT_ESCAPED '%q' "$SCRIPT_PATH"
    printf -v CATEGORY_ESCAPED '%q' "$category"

    MODE="${category}:${SCRIPT_ESCAPED} --mode ${CATEGORY_ESCAPED}"

    if [[ -z "$MODES" ]]; then
        MODES="$MODE"
    else
        MODES="$MODES,$MODE"
    fi

done < <(
    find "$WALLPAPER_DIR" -mindepth 1 -maxdepth 1 -type d \
        -printf '%f\n' | sort
)

# NO FOLDERS FOUND
[[ -z "$MODES" ]] && exit 1

# ------------------------------------------------
# LAUNCH ROFI
# ------------------------------------------------

rofi \
    -show "$FIRST_CATEGORY" \
    -modi "$MODES" \
    -show-icons \
    -theme "$ROFI_THEME" \
    -theme-str "
        window {
            width: 1100px;
            height: 560px;
        }

        listview {
            columns: ${COLUMNS};
            lines: ${LINES};
        }

        element-icon {
            size: ${THUMB_SIZE}px;
        }
    "

