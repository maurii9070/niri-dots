#!/bin/bash

# Sets a random wallpaper from ~/.config/niri/wallpapers/
# If the folder is empty, falls back to a solid dark background.

WALLPAPER_DIR="$HOME/.config/niri/wallpapers"

if [ -d "$WALLPAPER_DIR" ] && [ "$(ls -A "$WALLPAPER_DIR" 2>/dev/null)" ]; then
    wallpaper=$(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" -o -iname "*.bmp" \) | shuf -n 1)
    if [ -n "$wallpaper" ]; then
        pkill swaybg || true
        swaybg -m fill -i "$wallpaper" &
        disown
        exit 0
    fi
fi

# Fallback: solid dark background
pkill swaybg || true
swaybg -m solid_color -c "#121212" &
disown
