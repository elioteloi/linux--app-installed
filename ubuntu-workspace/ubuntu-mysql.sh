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

# install mySQL
if command -v mysql >/dev/null 2>&1; then
    echo "MySQL is already installed"
else
     # Download MySQL APT repository package
    echo "Installing MySQL..."

    curl -L https://dev.mysql.com/get/mysql-apt-config_0.8.30-1_all.deb -o mysql-apt-config.deb
    sudo apt install -y ./mysql-apt-config.deb
    sudo apt update -y
    sudo apt install -y mysql-server

    echo "MySQL is installed successfully."
fi

echo ""
echo "-----------------------------------------------"

