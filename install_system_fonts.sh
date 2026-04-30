#!/bin/bash

# Exit on error
set -e

echo "--- Installing System Fonts (JetBrains Mono, Atkinson, Inter) ---"
sudo dnf install -y jetbrains-mono-fonts-all atkinson-hyperlegible-next-fonts rsms-inter-fonts curl

echo "--- Installing MesloLGS NF (for Icon Fallback) ---"
mkdir -p ~/.local/share/fonts
if [ ! -f ~/.local/share/fonts/MesloLGS_NF_Regular.ttf ]; then
    echo "Downloading MesloLGS NF..."
    curl -fLo ~/.local/share/fonts/MesloLGS_NF_Regular.ttf "https://github.com/romkatv/powerlevel10k-media/raw/master/MesloLGS%20NF%20Regular.ttf"
else
    echo "MesloLGS NF is already installed."
fi

# Update font cache
echo "Updating font cache..."
fc-cache -f

echo ""
echo "Which font would you like to use for the System UI?"
echo "1) Inter (Modern, Sharp)"
echo "2) Atkinson Hyperlegible (Maximum Readability)"
read -p "Enter choice [1 or 2]: " choice

case $choice in
    1)
        UI_FONT="Inter 11"
        DOC_FONT="Inter 11"
        TITLE_FONT="Inter Bold 11"
        echo "Selected Inter."
        ;;
    2)
        UI_FONT="Atkinson Hyperlegible Next 11"
        DOC_FONT="Atkinson Hyperlegible Next 11"
        TITLE_FONT="Atkinson Hyperlegible Next Bold 11"
        echo "Selected Atkinson Hyperlegible."
        ;;
    *)
        echo "Invalid choice. Defaulting to Inter."
        UI_FONT="Inter 11"
        DOC_FONT="Inter 11"
        TITLE_FONT="Inter Bold 11"
        ;;
esac

echo "--- Configuring GNOME Fonts ---"
# Set UI Fonts
gsettings set org.gnome.desktop.interface font-name "$UI_FONT"
gsettings set org.gnome.desktop.interface document-font-name "$DOC_FONT"
gsettings set org.gnome.desktop.wm.preferences titlebar-font "$TITLE_FONT"

# Set MesloLGS NF as the Monospace/Terminal Default
gsettings set org.gnome.desktop.interface monospace-font-name 'MesloLGS NF 12'

echo "----------------------------------------------------"
echo "Setup Complete!"
echo "- UI Font: $UI_FONT"
echo "- Terminal Font: MesloLGS NF 12"
echo "- Icon Fallback: MesloLGS NF (Installed to ~/.local/share/fonts)"
echo "----------------------------------------------------"
