#!/bin/bash

# Restore script for ddterm configuration
# Usage: ./restore_ddterm_config.sh [config_file]

CONFIG_FILE="${1:-ddterm_config.dconf}"

if [ ! -f "$CONFIG_FILE" ]; then
    echo "Error: Configuration file '$CONFIG_FILE' not found."
    exit 1
fi

echo "Restoring ddterm configuration from $CONFIG_FILE..."
dconf load /com/github/amezin/ddterm/ < "$CONFIG_FILE"

if [ $? -eq 0 ]; then
    echo "Successfully restored ddterm configuration."
    echo "Note: You might need to restart GNOME Shell or the extension for changes to take effect."
else
    echo "Failed to restore ddterm configuration."
    exit 1
fi
