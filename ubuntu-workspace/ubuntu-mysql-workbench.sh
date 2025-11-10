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

# install MySQL Workbench
if command -v mysql-workbench >/dev/null 2>&1; then
    echo "MySQL Workbench is already installed."
else
    echo "Installing MySQL Workbench..."
    sudo apt-get install -y mysql-workbench
    echo "MySQL Workbench installed successfully."
fi

echo ""
echo "-----------------------------------------------"
