#!/bin/bash

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

TITLE='Ubuntu Installer'

set -e

sudo apt update && sudo apt upgrade -y

if command -v figlet >/dev/null 2>&1; then 
    echo "Filget is already installed"
else 
    echo "Installing Figlet..."

	sudo apt-get update -y
	sudo apt-get install -y figlet wget
	sudo apt-get install -y dialog
fi

echo ""
echo -e "${YELLOW}$(figlet -f big ${TITLE})${NC}"
echo "-----------------------------------------------"
echo ""

# install vscode
if command -v code  >/dev/null 2>&1; then
    echo "Vscode is already installed"
else 
    echo "Installing Vscode..."

    curl -L "https://code.visualstudio.com/sha/download?build=stable&os=linux-deb-x64" -o code_latest_amd64.deb
    sudo apt install -y ./code_latest_amd64.deb
    echo "Vscode is installed successfully."

fi

# install discord
if command -v discord  >/dev/null 2>&1; then
    echo "Discord is already installed"
else 
    echo "Installing Discord..."

    curl -L "https://discord.com/api/download?platform=linux&format=deb" -o discord.deb
    sudo apt install -y ./discord.deb
    echo "Discord is installed successfully."

fi

# install spotify
if command -v spotify >/dev/null 2>&1; then
    echo "Spotify is already installed"
else 
    echo "Installing Spotify..."

    curl -sS https://download.spotify.com/debian/pubkey_C85668DF69375001.gpg | sudo gpg --dearmor --yes -o /etc/apt/trusted.gpg.d/spotify.gpg
    echo "deb https://repository.spotify.com stable non-free" | sudo tee /etc/apt/sources.list.d/spotify.list

    sudo apt-get update && sudo apt-get install -y spotify-client
    echo "Spotify is installed successfully."
fi

# install postman
if command -v postman >/dev/null 2>&1; then
    echo "Postman is already installed"
else 
    echo "Installing Postman..."

    curl -L https://dl.pstmn.io/download/latest/linux_64 -o postman.tar.gz

    # Extract the archive
    tar -xzf postman.tar.gz

    # Move to /opt (recommended location for applications)
    sudo mv Postman /opt/

    # Create a symlink so you can launch it with "postman"
    sudo ln -s /opt/Postman/Postman /usr/local/bin/postman
    
    echo "Postman is installed successfully."
fi

# install docker
if command -v docker >/dev/null 2>&1; then
    echo "Docker is already installed"
else
    echo "Installing Docker..."

    sudo apt install gnome-terminal

    # Set up Docker's apt repository
    sudo apt-get update
    sudo apt-get install ca-certificates curl
    sudo install -m 0755 -d /etc/apt/keyrings
    sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
    sudo chmod a+r /etc/apt/keyrings/docker.asc

    # Add the repository to Apt sources:
    echo \
    "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
    $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | \
    sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
    sudo apt-get update
    # To install the latest version, run
    sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

    # Verify that the installation is successful by running the hello-world image:
    sudo docker run hello-world

    # Download the latest DEB package
    curl -L "https://desktop.docker.com/linux/main/amd64/docker-desktop-amd64.deb" -o docker-desktop-amd64.deb

    # Install the package using apt
    sudo apt-get update

    sudo apt-get install -y ./docker-desktop-amd64.deb
    echo "Docker is installed successfully."
fi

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

    echo "Arduino IDE is installed successfully."

fi

# install android studio
if command -v studio >/dev/null 2>&1; then
    echo "Android Studio is already installed"
else
    echo "Installing android studio..."
    curl -L https://redirector.gvt1.com/edgedl/android/studio/ide-zips/2025.2.1.7/android-studio-2025.2.1.7-linux.tar.gz -o android-studio.tar.gz
    # Extract the archive
    tar -xzf android-studio.tar.gz

    # Move to /opt (recommended location for applications)
    sudo mv android-studio /opt/

    # Create a symlink so you can launch it with "studio"
    sudo ln -s /opt/android-studio/bin/studio.sh /usr/local/bin/studio

    echo "Android Studio is installed successfully."

fi

# install virtual machine manager
if command -v virt-manager >/dev/null 2>&1; then
    echo "Virtual Machine Manager is already installed"
else 
    echo "Installing virtual machine manager..."
    sudo apt-get install -y virt-manager
    echo "Virtual Machine Manager is installed successfully."
fi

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

# install MySQL Workbench
if command -v mysql-workbench >/dev/null 2>&1; then
    echo "MySQL Workbench is already installed."
else
    echo "Installing MySQL Workbench..."
    sudo apt-get install -y mysql-workbench
    echo "MySQL Workbench installed successfully."
fi


# install jellyfin
if command -v jellyfin >/dev/null 2>&1; then  
    echo "Jellyfin is already installed"
else

    echo "Installing Jellyfin..."
    curl -L https://repo.jellyfin.org/files/server/ubuntu/latest-stable/amd64/jellyfin-server_10.11.2+ubu2004_amd64.deb -o jellyfin.deb
    sudo apt install -y ./jellyfin.deb
    echo "Jellyfin installed successfully."

fi

# install kicad
if command -v kicad >/dev/null 2>&1; then
    echo "kicad is already installed"
else
    echo "Installing Kicad..."
    sudo add-apt-repository -y ppa:kicad/kicad-9.0-releases
    sudo apt update -y
    sudo apt install kicad -y
    echo "Kicad installed successfully."
fi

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