#!/usr/bin/env bash

## RUN AFTER INSTALLING PACKAGES

# MAKE SCRIPTS EXECUTABLE
chmod +x ~/.config/hypr/scripts/*.sh
chmod +x ~/.config/waybar/scripts/toggle_waybar.sh
chmod +x ~/.config/settings/launcher

# INSTALL FONTS
mkdir -p ~/.local/share/fonts
mv other_stuff/fonts/* ~/.local/share/fonts
echo "Fonts installed. Set with nwg-look."

# ADDING FASTFETCH TO BASH.RC
echo "fastfetch" >> ~/.bashrc
source ~/.bashrc

# START WAYBAR
~/.config/waybar/scripts/toggle_waybar.sh

# SET DARK THEME
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
