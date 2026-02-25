#!/bin/bash

# =================================================================
# Title: License & Update Automator for AlmaLinux (cPanel Stack)
# Description: Sequentially updates licenses and binaries.
# =================================================================

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
  echo "Please run as root"
  exit
fi

# Define colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

# The URL for the pre-activation script
PRE_URL="https://script.licensedl.com/pre.sh"

# Function to run the license sync and the update binary
process_license() {
    local SERVICE=$1
    local UPDATE_BIN=$2

    echo -e "${YELLOW}>>> Processing: $SERVICE${NC}"
    
    # Execute the pre-script silently
    if bash <(curl -4 -s $PRE_URL) "$SERVICE"; then
        # Check if the update binary exists before running it
        if [ -f "$UPDATE_BIN" ]; then
            $UPDATE_BIN
            if [ $? -eq 0 ]; then
                echo -e "${GREEN}[SUCCESS]${NC} $SERVICE is active and updated.\n"
            else
                echo -e "${RED}[ERROR]${NC} $SERVICE update binary ($UPDATE_BIN) failed.\n"
            fi
        else
            echo -e "${RED}[SKIPPED]${NC} Binary $UPDATE_BIN not found.\n"
        fi
    else
        echo -e "${RED}[FATAL]${NC} Could not fetch or run pre-script for $SERVICE.\n"
    fi
}

# --- Execution Block ---
echo -e "${GREEN}Starting Global License Update Sequence...${NC}"

process_license "cPanel" "/usr/bin/update_cpanelv2"
process_license "CloudLinux" "/usr/bin/update_cloudv2"
process_license "LiteSpeed" "/usr/bin/update_lswsv2"
process_license "Softaculous" "/usr/bin/update_soft"
process_license "Imunify360" "/usr/bin/update_imunify"
process_license "JetBackup" "/usr/bin/update_jetbackup"

echo -e "${GREEN}All tasks finished.${NC}"
