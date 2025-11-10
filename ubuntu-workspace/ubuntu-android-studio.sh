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

# install android studio
if command -v studio >/dev/null 2>&1; then
    echo "Android Studio is already installed"
else
    echo "Installing Android Studio..."
    curl -L https://redirector.gvt1.com/edgedl/android/studio/ide-zips/2025.2.1.7/android-studio-2025.2.1.7-linux.tar.gz -o android-studio.tar.gz
    # Extract the archive
    tar -xzf android-studio.tar.gz

    # Move to /opt (recommended location for applications)
    sudo mv android-studio /opt/

    # Create a symlink so you can launch it with "studio"
    sudo ln -s /opt/android-studio/bin/studio.sh /usr/local/bin/studio

    echo "Android Studio is installed successfully."

fi

echo ""
echo "-----------------------------------------------"
