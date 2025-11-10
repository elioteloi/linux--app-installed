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

# install arduino ide
if command -v arduino >/dev/null 2>&1; then
    echo "Arduino IDE is already installed."
else
    echo "Installing Arduino IDE..."

    # Download the latest Arduino IDE (2.x version)
    curl -L https://downloads.arduino.cc/arduino-ide/arduino-ide_2.3.2_Linux_64bit.AppImage -o arduino-ide.AppImage

    # Make it executable
    chmod +x arduino-ide.AppImage

    # Create a folder
    sudo mkdir -p /opt/arduino-ide

    # Move to /opt
    sudo mv arduino-ide.AppImage /opt/arduino-ide

    # Create a symlink for easy command-line access
    sudo ln -sf /opt/arduino-ide /usr/local/bin/arduino
        echo "Blender installed successfully."

fi

echo ""
echo "-----------------------------------------------"
