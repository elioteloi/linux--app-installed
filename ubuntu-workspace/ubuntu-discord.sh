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

# install discord
if command -v discord  >/dev/null 2>&1; then
    echo "Discord is already installed"
else 
    echo "Installing Discord..."

    curl -L "https://discord.com/api/download?platform=linux&format=deb" -o discord.deb
    sudo apt install -y ./discord.deb
    echo "Discord is installed successfully."

fi

echo ""
echo "-----------------------------------------------"
