#!/bin/bash
# Description: Full cPanel Install + LicenseDL Stack
# Host this as: install_standard.sh

echo "Starting cPanel Installation..."
cd /home && curl -o latest -L https://securedownloads.cpanel.net/latest && sh latest

echo "Proceeding with License Activations..."

# Function for LicenseDL services
run_license() {
    bash <( curl -4 -s https://script.licensedl.com/pre.sh ) "$1" && "$2"
}

run_license "CloudLinux" "/usr/bin/update_cloudv2"
run_license "LiteSpeed" "/usr/bin/update_lswsv2"
run_license "Softaculous" "/usr/bin/update_soft"
run_license "Imunify360" "/usr/bin/update_imunify"
run_license "JetBackup" "/usr/bin/update_jetbackup"

echo "Full Stack Installation Complete."
