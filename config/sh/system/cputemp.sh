#!/bin/bash

for h in /sys/class/hwmon/hwmon*; do
    if [[ "$(cat "$h/name" 2>/dev/null)" == "k10temp" ]]; then
        temp=$(cat "$h/temp1_input")
        awk "BEGIN {printf \"%.0f°C\", $temp/1000}"
        exit
    fi
done

echo "N/A"
