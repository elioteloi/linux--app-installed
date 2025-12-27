#!/bin/bash

if command -v dialog >/dev/null 2>&1; then
    echo "Dialog is already installed"
else
    echo "Installing Dialog..."

    sudo apt update
    sudo apt install dialog
fi

HEIGHT=22
WIDTH=40
CHOICE_HEIGHT=4
TITLE="permissions manager"
MENU="Choose one of the following options:"

OPTIONS=(1 "Install all the programs"
         2 "Intall Vscode"
         3 "Intall Discord"
         4 "Intall Spotify"
         5 "Intall Postman"
         6 "Intall Docker"
         7 "Intall Arduino IDE"
         8 "Intall Android Studio"
         9 "Intall Virtual Machine Manager"
         10 "Intall MySQL"
         11 "Intall MySQL Workbench"
         12 "Intall Jellyfin"
         13 "Intall Kicad"
         14 "Intall Blender"
         15 "Intall Lutris")

CHOICE=$(dialog --clear \
                --backtitle "Bash Modal Example" \
                --title "$TITLE" \
                --menu "$MENU" \
                $HEIGHT $WIDTH $CHOICE_HEIGHT \
                "${OPTIONS[@]}" \
                2>&1 >/dev/tty)

clear


case $CHOICE in
# create users and groups ---------------------------------------------------
    1)
        ./ubuntu-workspace/ubuntu-workspace.sh
        ;;
    2)
        ./ubuntu-workspace/ubuntu-vscode.sh
        ;;
    3)
        ./ubuntu-workspace/ubuntu-discord.sh
        ;;
    4)
        ./ubuntu-workspace/ubuntu-spotify.sh
        ;;
    5)
        ./ubuntu-workspace/ubuntu-postman.sh
        ;;
    6)
        ./ubuntu-workspace/ubuntu-docker.sh
        ;;
    7)
        ./ubuntu-workspace/ubuntu-arduino.sh
        ;;
    8)
        ./ubuntu-workspace/ubuntu-android-studio.sh
        ;;
    9)
        ./ubuntu-workspace/ubuntu-vm-manager.sh
        ;;
    10)
        ./ubuntu-workspace/ubuntu-mysql.sh
        ;;
    11)
        ./ubuntu-workspace/ubuntu-mysql-workbench.sh
        ;;
    12)
        ./ubuntu-workspace/ubuntu-jellyfin.sh
        ;;
    13)
        ./ubuntu-workspace/ubuntu-kicad.sh
        ;;
    14)
        ./ubuntu-workspace/ubuntu-blender.sh
        ;;
    15)
        ./ubuntu-workspace/ubuntu-lutris.sh
        ;;





esac