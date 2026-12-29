#!/bin/bash

LOCKFILE="/tmp/clipboard-notify.lock"
LAST_FILE="/tmp/clipboard-notify.last"

exec 9>"$LOCKFILE"
flock -n 9 || exit 0

rm -f "$LAST_FILE"

wl-paste --watch bash -c '
    LAST_FILE="/tmp/clipboard-notify.last"

    TYPES=$(wl-paste --list-types 2>/dev/null) || exit 0

    if echo "$TYPES" | grep -q "^image/"; then
        HASH=$(wl-paste 2>/dev/null | md5sum | awk "{print \$1}")

        [[ -z "$HASH" ]] && exit 0
        [[ "$HASH" == "$(cat "$LAST_FILE" 2>/dev/null)" ]] && exit 0

        echo "$HASH" > "$LAST_FILE"

        notify-send -r 9991 "Copied to clipboard" "🖼️ Image copied"

    elif echo "$TYPES" | grep -Eq "^(text/|UTF8_STRING$|STRING$|TEXT$)"; then
        CONTENT=$(wl-paste --no-newline 2>/dev/null) || exit 0

        [[ -z "$CONTENT" ]] && exit 0

        HASH=$(printf "%s" "$CONTENT" | md5sum | awk "{print \$1}")

        [[ "$HASH" == "$(cat "$LAST_FILE" 2>/dev/null)" ]] && exit 0

        echo "$HASH" > "$LAST_FILE"

        notify-send -r 9991 "Copied to clipboard" "${CONTENT:0:200}"
    fi
'

