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

# install postman
if command -v postman >/dev/null 2>&1; then
    echo "Postman is already installed"
else 
    curl -L https://dl.pstmn.io/download/latest/linux_64 -o postman.tar.gz

    # Extract the archive
    tar -xzf postman.tar.gz

    # Move to /opt (recommended location for applications)
    sudo mv Postman /opt/

    # Create a symlink so you can launch it with "postman"
    sudo ln -s /opt/Postman/Postman /usr/local/bin/postman
    
    echo "Postman is installed successfully."
fi

echo ""
echo "-----------------------------------------------"
