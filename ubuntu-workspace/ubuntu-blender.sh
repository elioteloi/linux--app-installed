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

# install blender
if command -v blender >/dev/null 2>&1; then
    echo "Blender is already installed"
else
    echo "Installing Blender..."
    curl -L https://www.blender.org/download/release/Blender4.5/blender-4.5.4-linux-x64.tar.xz -o blender.tar.xz
    
    # Extract
    tar -xf blender.tar.xz

    # Move to /opt for system-wide use (optional)
    sudo mv blender-4.5.4-linux-x64 /opt/blender

    # Create a symlink for easy access
    sudo ln -s /opt/blender/blender /usr/local/bin/blender
    echo "Blender installed successfully."
fi

echo ""
echo "-----------------------------------------------"
