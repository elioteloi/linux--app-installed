#!/bin/bash

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

TITLE='Ubuntu Installer'

set -e

sudo apt update && sudo apt upgrade -y

if command -v figlet >/dev/null 2>&1; then 
	echo "Figlet is installed"
else 
	echo "Figlet is not installed"

	sudo apt-get update -y
	sudo apt-get install -y figlet wget
	sudo apt-get install -y dialog
fi

echo ""
echo -e "${YELLOW}$(figlet -f big ${TITLE})${NC}"
echo "-----------------------------------------------"
echo ""

# install lutris
if command -v lutris >/dev/null 2>&1; then
    echo "Lutris is already installed"
else
    curl -L https://github.com/lutris/lutris/releases/download/v0.5.18/lutris_0.5.18_all.deb -o lutris.deb
    sudo apt install -y ./lutris.deb
    echo "Lutris installed successfully."

fi

echo ""
echo "-----------------------------------------------"
