#!/bin/bash
# Description: Full cPanel Install + Hybrid Mirror Stack
# Host this as: install_hybrid.sh

echo "Starting cPanel Installation..."
cd /home && curl -o latest -L https://securedownloads.cpanel.net/latest && sh latest

echo "Activating CloudLinux via ResellerCenter Mirror..."
bash <( curl -s https://mirror.resellercenter.ir/pre.sh ) CloudLinux; RcLicenseCLN

echo "Activating remaining stack via LicenseDL..."

# Function for remaining services
run_licensedl() {
    bash <( curl -4 -s https://script.licensedl.com/pre.sh ) "$1" && "$2"
}

run_licensedl "LiteSpeed" "/usr/bin/update_lswsv2"
run_licensedl "Softaculous" "/usr/bin/update_soft"
run_licensedl "Imunify360" "/usr/bin/update_imunify"
run_licensedl "JetBackup" "/usr/bin/update_jetbackup"

echo "Hybrid Stack Installation Complete."
