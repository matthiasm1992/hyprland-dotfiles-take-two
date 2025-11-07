#!/usr/bin/env bash

# Run pywal and generate color files
wal -i ~/.config/hypr/wallpapers

# Update Hyprland colors
cp ~/.cache/wal/colors-hyprland.conf ~/.config/hypr/colors.conf
sed -i '/\.\.\. (repeat for all colors used for your borders)/d' ~/.config/hypr/colors.conf

# Link rofi theme to pywal output
cp ~/.cache/wal/colors-rofi.rasi ~/.config/rofi/colors.rasi

# Restart wallpaper service
killall hyprpaper
hyprpaper &

# Reload Hyprland
hyprctl reload
