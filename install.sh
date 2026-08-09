#!/bin/bash

#THEME_DIR="/usr/share/grub/themes/Asuka_grub_theme/"
THEME_DIR="/home/Matvey/test/"
DIR="$(cd "$(dirname "$0")" && pwd)"

#if [ "$EUID" -ne 0 ];  then
#	echo "Please run script with sudo"
#	exit 1
#fi

if [[ -d "$THEME_DIR" ]]; then
	rm -rf "$THEME_DIR"
fi
mkdir -p "$THEME_DIR"

cp -a "$DIR/icons" "$THEME_DIR"
cp -a "$DIR/"*.png "$THEME_DIR"
cp -a "$DIR/"*.pf2 "$THEME_DIR"
cp -a "$DIR/theme.txt" "$THEME_DIR"

if [[ -f /etc/default/grub.bak ]]; then
	echo ""
else
	cp -an /etc/default/grub /etc/default/grub.bak
fi
