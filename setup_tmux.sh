#!/bin/bash

# Exit on error
set -e

echo "--- Installing tmux and Dependencies ---"
sudo dnf install -y tmux git wget

echo "--- Cleaning up old TPM and Plugin Cache ---"
rm -rf ~/.tmux/plugins/

echo "--- Setting up Dreams of Code tmux configuration ---"

# Create config directory
mkdir -p ~/.config/tmux

# Download the config directly
wget -O ~/.config/tmux/tmux.conf https://raw.githubusercontent.com/dreamsofcode-io/tmux/refs/heads/main/tmux.conf

# Clone TPM (Tmux Package Manager)
echo "Cloning a fresh TPM..."
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

echo "----------------------------------------------------"
echo "Setup Complete!"
echo "- Old TPM and plugins cleared."
echo "- tmux config downloaded to ~/.config/tmux/tmux.conf"
echo ""
echo "IMPORTANT: Start tmux and press 'Ctrl + Space' then 'I' (capital I)"
echo "to install the plugins (Catppuccin theme, etc.)"
echo "----------------------------------------------------"
