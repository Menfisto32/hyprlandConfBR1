#!/bin/bash


BASE_DIR="$HOME/Pictures/pozadine"


if [ ! -d "$BASE_DIR" ]; then
    notify-send "Greška" "Folder $BASE_DIR ne postoji!"
    exit 1
fi


cd "$BASE_DIR"
CHOICE=$(find . -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" \) | sed 's|^\./||' | wofi --dmenu --prompt "Izaberi pozadinu:")


if [ -n "$CHOICE" ]; then
    awww img "$BASE_DIR/$CHOICE"
fi