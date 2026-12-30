#!/bin/sh
WP_FOLDER=~/.local/share/dwm-and-hypr/assets/wallpapers/
PID=$(pidof swaybg)
FILE=$(find "$WP_FOLDER" -type f -name '*.png' -o -name '*.jpg' | shuf -n1)

swaybg -i "$FILE" -m fill &
