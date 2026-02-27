#!/bin/bash

#replace PASSWORD with your password or use a secret file

update () {
	echo "PASSWORD" | sudo -S apt-get update && sudo apt-get upgrade -y && sudo apt autoremove -y && sudo apt autoclean && flatpak update -y #&& snap refresh --list && sudo snap refresh
}

if update; then
    echo "update succeeded"
else
    echo "update failed"
    exit 1
fi
