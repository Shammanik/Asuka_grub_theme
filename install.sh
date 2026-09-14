#!/bin/bash

THEME_DIR="/usr/share/grub/themes/Asuka_grub_theme"
DIR="$(cd "$(dirname "$0")" && pwd)/asuka"

if [ "$EUID" -ne 0 ];  then
	echo "Please run script with sudo"
	exit 1
fi

if [[ -d "$THEME_DIR" ]]; then
	rm -rf "$THEME_DIR"
fi
mkdir -p "$THEME_DIR"

cp -a "$DIR/icons" "$THEME_DIR"
cp -a "$DIR/"*.png "$THEME_DIR"
cp -a "$DIR/"*.pf2 "$THEME_DIR"
cp -a "$DIR/theme.txt" "$THEME_DIR"

echo "Set Asuka grub theme..."

if [[ -f /etc/default/grub.bak ]]; then
	echo "You already have grub.bak"
else
	cp -an /etc/default/grub /etc/default/grub.bak
	echo "Created /etc/default/grub.bak"
fi

# GRUB_THEME
if grep "GRUB_THEME=" /etc/default/grub 2>&1 >/dev/null; then
	sed -i "s|.*GRUB_THEME=.*|GRUB_THEME=\"${THEME_DIR}/theme.txt\"|" /etc/default/grub
else
    echo "GRUB_THEME=\"${THEME_DIR}/theme.txt\"" >> /etc/default/grub
fi

# GRUB_BACKGROUND
if grep "GRUB_BACKGROUND=" /etc/default/grub 2>&1 >/dev/null; then
    sed -i "s|.*GRUB_BACKGROUND=.*|GRUB_BACKGROUND=\"${THEME_DIR}/background.jpg\"|" /etc/default/grub
else
    echo "GRUB_BACKGROUND=\"${THEME_DIR}/background.jpg\"" >> /etc/default/grub
fi

# GRUB_GFXMODE
if grep "GRUB_GFXMODE=" /etc/default/grub 2>&1 >/dev/null; then
    sed -i "s|.*GRUB_GFXMODE=.*|GRUB_GFXMODE=1920x1080,auto|" /etc/default/grub
else
    echo "GRUB_GFXMODE=1920x1080,auto" >> /etc/default/grub
fi

# GRUB_TERMINAL
if grep "GRUB_TERMINAL=console" /etc/default/grub 2>&1 >/dev/null || grep "GRUB_TERMINAL=\"console\"" /etc/default/grub 2>&1 >/dev/null; then
    sed -i "s|.*GRUB_TERMINAL=.*|#GRUB_TERMINAL=console|" /etc/default/grub
fi

# GRUB_TERMINAL_OUTPUT
if grep "GRUB_TERMINAL_OUTPUT=console" /etc/default/grub 2>&1 >/dev/null || grep "GRUB_TERMINAL_OUTPUT=\"console\"" /etc/default/grub 2>&1 >/dev/null; then
    sed -i "s|.*GRUB_TERMINAL_OUTPUT=.*|#GRUB_TERMINAL_OUTPUT=console|" /etc/default/grub
fi

echo "Updating grub config file"

if command -v update-grub; then
    update-grub
elif command -v grub-mkconfig; then
    grub-mkconfig -o /boot/grub/grub.cfg    
fi

echo "You succesfully installed Asuka grub theme!"
echo "You need to reboot you PC and enjoy new theme!"
