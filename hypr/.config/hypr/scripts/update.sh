#!/bin/env bash

# Extract the color from the colors.json file (color0 corresponds to .colors.color0)
BORDER_COLOR=$(jq -r '.colors.color0' ~/.cache/wal/colors.json)
INACTIVE_BORDER_COLOR=$(jq -r '.colors.color1' ~/.cache/wal/colors.json)

# Set the border color in Hyprland using `hyprctl keyword`
hyprctl keyword decoration.border_color "$BORDER_COLOR"
hyprctl keyword decoration.border_inactive_color "$INACTIVE_BORDER_COLOR"

hyprctl reload
