#!/bin/bash

DISK="/"

df -B1 "$DISK" | awk '
NR==2 {
    used=$3 / 1073741824
    total=$2 / 1073741824

    printf "{\"text\":\"%.2f GB\", \"tooltip\":\"Disk usage: %.2f GB / %.2f GB (%s)\"}\n", used, used, total, int($3 * 100 / $2) "%"
}' | sed 's/\./,/g'


