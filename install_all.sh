#!/bin/bash

# Master installation script to run all setup scripts
# Continues even if a single script fails

cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

SCRIPTS=(
    "install_macos_theme.sh"
    "install_system_fonts.sh"
    "install_plymouth_circle_hud.sh"
    "restore_ddterm_config.sh"
    "setup_extensions.sh"
    "install_zen.sh"
    "setup_tmux.sh"
)

echo -e "${BLUE}Starting master installation process...${NC}"

declare -A RESULTS
EXIT_CODE=0

for SCRIPT in "${SCRIPTS[@]}"; do
    echo -e "\n${BLUE}==========================================${NC}"
    echo -e "${BLUE}Running: $SCRIPT${NC}"
    echo -e "${BLUE}==========================================${NC}"
    
    if [ -f "$SCRIPT" ]; then
        chmod +x "$SCRIPT"
        ./"$SCRIPT"
        
        if [ $? -eq 0 ]; then
            RESULTS["$SCRIPT"]="SUCCESS"
            echo -e "\n${GREEN}✓ $SCRIPT finished successfully.${NC}"
        else
            RESULTS["$SCRIPT"]="FAILED"
            EXIT_CODE=1
            echo -e "\n${RED}✗ $SCRIPT failed. Moving to next script...${NC}"
        fi
    else
        RESULTS["$SCRIPT"]="NOT FOUND"
        EXIT_CODE=1
        echo -e "\n${RED}✗ $SCRIPT not found.${NC}"
    fi
done

echo -e "\n${BLUE}==========================================${NC}"
echo -e "${BLUE}Installation Summary:${NC}"
echo -e "${BLUE}==========================================${NC}"

for SCRIPT in "${SCRIPTS[@]}"; do
    STATUS=${RESULTS["$SCRIPT"]}
    if [ "$STATUS" == "SUCCESS" ]; then
        echo -e "${GREEN}$SCRIPT: $STATUS${NC}"
    else
        echo -e "${RED}$SCRIPT: $STATUS${NC}"
    fi
done

echo -e "\n${BLUE}Master installation process completed.${NC}"
exit "$EXIT_CODE"
