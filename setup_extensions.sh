#!/bin/bash

# GNOME Extensions Setup for Fedora
set -e

BLUE='\033[0;34m'
GREEN='\033[0;32m'
NC='\033[0m'

echo -e "${BLUE}Installing GNOME Extensions from Fedora repositories...${NC}"

# 1. Install via DNF
sudo dnf install -y \
    gnome-shell-extension-dash-to-dock \
    gnome-shell-extension-blur-my-shell \
    gnome-shell-extension-user-theme \
    gnome-shell-extension-appindicator \
    gnome-shell-extension-just-perfection \
    gnome-tweaks

echo -e "${GREEN}Extensions installed. Enabling...${NC}"

EXTENSIONS=(
    "dash-to-dock@micxgx.gmail.com"
    "blur-my-shell@aunetx"
    "user-theme@gnome-shell-extensions.gcampax.github.com"
    "appindicatorsupport@rgcjonas.gmail.com"
    "just-perfection-desktop@just-perfection"
)

for ext in "${EXTENSIONS[@]}"; do
    gnome-extensions enable "$ext" || echo -e "Note: $ext will be active after next login."
done

echo -e "${BLUE}Extension setup complete.${NC}"
