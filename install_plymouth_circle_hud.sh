#!/bin/bash

# Script to install adi1090x Plymouth themes and apply 'Circle HUD' (Pack 1)
# Supports Debian-based and Fedora-based systems.

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}Starting Plymouth 'Circle HUD' theme installation...${NC}"

# Detect OS
if [ -f /etc/debian_version ]; then
    OS="debian"
    PKG_MANAGER="apt"
elif [ -f /etc/fedora-release ]; then
    OS="fedora"
    PKG_MANAGER="dnf"
else
    echo -e "${RED}Unsupported OS. This script supports Debian or Fedora based systems.${NC}"
    exit 1
fi

echo -e "${BLUE}Detected OS: $OS${NC}"

# Install dependencies
echo -e "${BLUE}Installing dependencies...${NC}"
if [ "$OS" == "debian" ]; then
    sudo apt update
    sudo apt install -y git plymouth plymouth-themes
elif [ "$OS" == "fedora" ]; then
    sudo dnf install -y git plymouth plymouth-system-theme plymouth-graphics-libs plymouth-plugin-script
fi

# Create temporary directory for cloning
TEMP_DIR=$(mktemp -d)
echo -e "${BLUE}Cloning repository to $TEMP_DIR...${NC}"
git clone --depth 1 https://github.com/adi1090x/plymouth-themes.git "$TEMP_DIR"

# Path to the theme in the repo
THEME_NAME="circle_hud"
THEME_SRC_DIR="$TEMP_DIR/pack_1/$THEME_NAME"
THEME_DEST_DIR="/usr/share/plymouth/themes/$THEME_NAME"

if [ ! -d "$THEME_SRC_DIR" ]; then
    echo -e "${RED}Error: Theme '$THEME_NAME' not found in pack_1 of the repository.${NC}"
    exit 1
fi

# Copy theme to system directory
echo -e "${BLUE}Copying theme to $THEME_DEST_DIR...${NC}"
sudo cp -r "$THEME_SRC_DIR" /usr/share/plymouth/themes/

# Apply theme
echo -e "${BLUE}Applying '$THEME_NAME' theme...${NC}"
if [ "$OS" == "debian" ]; then
    # Register with update-alternatives
    sudo update-alternatives --install /usr/share/plymouth/themes/default.plymouth default.plymouth "$THEME_DEST_DIR/$THEME_NAME.plymouth" 100
    
    # Set as default (non-interactive)
    sudo update-alternatives --set default.plymouth "$THEME_DEST_DIR/$THEME_NAME.plymouth"
    
    echo -e "${BLUE}Updating initramfs...${NC}"
    sudo update-initramfs -u
elif [ "$OS" == "fedora" ]; then
    sudo plymouth-set-default-theme -R "$THEME_NAME"
    
    # In some Fedora versions -R might not be enough or available
    echo -e "${BLUE}Rebuilding dracut...${NC}"
    sudo dracut -f
fi

# Cleanup
rm -rf "$TEMP_DIR"

echo -e "${GREEN}Installation complete! Please reboot to see the changes.${NC}"
echo -e "${BLUE}Note: If the theme doesn't appear, ensure you have 'quiet splash' in your GRUB_CMDLINE_LINUX in /etc/default/grub.${NC}"
