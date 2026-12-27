#!/usr/bin/env bash

types=$(wl-paste --list-types 2>/dev/null)

if [ -z "$types" ]; then
    echo "Clipboard is empty."

elif echo "$types" | grep -qE '^(text/plain|UTF8_STRING|STRING|TEXT)'; then
echo "================== CLIPBOARD =================="
    echo
    wl-paste --no-newline
    echo
    echo
    echo "==============================================="

elif echo "$types" | grep -q 'image/'; then
    echo "================= CLIPBOARD ==================="
    echo
    echo "       [ IMAGE COPIED ]"
    echo
    echo "Image MIME types:"
    echo "$types"
    echo
    echo "==============================================="

else
    echo "Clipboard contains non-text data."
    echo
    echo "Available MIME types:"
    echo "$types"
fi

echo
read -r -p "Press Enter to close..."
