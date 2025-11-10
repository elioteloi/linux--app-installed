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

# install jellyfin
if command -v jellyfin >/dev/null 2>&1; then  
    echo "Jellyfin is already installed"
else

    echo "Installing Jellyfin..."
    curl -L https://repo.jellyfin.org/files/server/ubuntu/latest-stable/amd64/jellyfin-server_10.11.2+ubu2004_amd64.deb -o jellyfin.deb
    sudo apt install -y ./jellyfin.deb
    echo "Jellyfin installed successfully."

fi

echo ""
echo "-----------------------------------------------"
