#!/bin/bash

echo ":: Transparency"

if [[ "$1" == "contransparencia" ]]; then

#theme1

# Update active and inactive window opacity dynamically
hyprctl -r eval 'hl.config({ decoration = { active_opacity = 0.9, inactive_opacity = 0.9 } })'

fi


if [[ "$1" ==  "sintransparencia" ]]; then

#theme2

# Update active and inactive window opacity dynamically
hyprctl -r eval 'hl.config({ decoration = { active_opacity = 1.0, inactive_opacity = 1.0  } })'

fi

