#!/usr/bin/env bash

# PACMAN PACKAGES
sudo pacman -S hyprpaper waybar firefox unzip rofi-wayland fastfetch thunar nwg-displays flatpak git nwg-look 

# INSTALLING YAY
git clone https://aur.archlinux.org/yay.git
cd yay 
makepkg -si

# YAY PACKAGES
yay -S pywal wlogout hyprlock walker-bin elephant elephant-desktopapplications elephant-files elephant-menus hyprpicker wl-clipboard