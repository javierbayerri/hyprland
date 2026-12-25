#!/bin/bash

LOCKFILE="/tmp/clipboard-notify.lock"
exec 9>"$LOCKFILE"
flock -n 9 || exit 0

LAST_FILE="/tmp/clipboard-notify.last"
rm -f "$LAST_FILE"

wl-paste --watch bash -c '
    LAST_FILE="/tmp/clipboard-notify.last"
    TYPES=$(wl-paste --list-types 2>/dev/null)

    if echo "$TYPES" | grep -q "^image/"; then
        # Hash the image bytes so identical consecutive triggers get ignored
        HASH=$(wl-paste 2>/dev/null | md5sum | cut -d" " -f1)
        [[ "$HASH" == "$(cat "$LAST_FILE" 2>/dev/null)" ]] && exit 0
        echo "$HASH" > "$LAST_FILE"

        notify-send -r 9991 -- "Copied to clipboard" "🖼️ Image copied"

    elif echo "$TYPES" | grep -q "^text/"; then
        CONTENT=$(wl-paste --no-newline 2>/dev/null | head -c 200)
        [[ -z "$CONTENT" ]] && exit 0

        HASH=$(printf "%s" "$CONTENT" | md5sum | cut -d" " -f1)
        [[ "$HASH" == "$(cat "$LAST_FILE" 2>/dev/null)" ]] && exit 0
        echo "$HASH" > "$LAST_FILE"

        notify-send -r 9991 -- "Copied to clipboard" "$CONTENT"
    fi
'


