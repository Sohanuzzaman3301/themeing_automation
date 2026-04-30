#!/bin/bash

# macOS Theme Installation for Fedora
# Installs MacTahoe (GTK/GDM) and Tela Icons


echo -e "${BLUE}Starting macOS theme installation...${NC}"

# 1. System Dependencies
echo -e "${GREEN}Installing build dependencies...${NC}"
sudo dnf install -y git sassc glib2-devel libxml2-devel gettext inkscape optipng

# 2. Cleanup old themes/icons
echo -e "${GREEN}Searching for and removing old theme versions...${NC}"
sudo rm -rf /usr/share/themes/WhiteSur* /usr/share/themes/MacTahoe* /usr/share/icons/Tela* /usr/share/icons/Vimix-cursors
rm -rf ~/.themes/WhiteSur* ~/.themes/MacTahoe* ~/.icons/Tela* ~/.icons/Vimix-cursors

# 3. Temporary Workspace
TEMP_DIR=$(mktemp -d)
cd "$TEMP_DIR"

# 4. Install MacTahoe GTK Theme
echo -e "${GREEN}Installing MacTahoe GTK Theme (Light & Dark)...${NC}"
git clone --depth 1 https://github.com/vinceliuice/MacTahoe-gtk-theme.git
cd MacTahoe-gtk-theme
./install.sh -l 

echo -e "${GREEN}Installing MacTahoe GDM Theme...${NC}"
sudo ./tweaks.sh -g 
cd ..

# 5. Install Tela Icon Theme
echo -e "${GREEN}Installing Tela Icon Theme...${NC}"
git clone --depth 1 https://github.com/vinceliuice/Tela-icon-theme.git
cd Tela-icon-theme
./install.sh
cd ..

# 6. Install Vimix Cursor Theme
echo -e "${GREEN}Installing Vimix Cursor Theme...${NC}"
git clone --depth 1 https://github.com/vinceliuice/Vimix-cursors.git
cd Vimix-cursors
./install.sh
cd ..

# 7. Apply Cursor Theme
echo -e "${GREEN}Setting Vimix-cursors as default...${NC}"
gsettings set org.gnome.desktop.interface cursor-theme 'Vimix-cursors'

# Clean up

rm -rf "$TEMP_DIR"

echo -e "${BLUE}Installation complete.${NC}"
