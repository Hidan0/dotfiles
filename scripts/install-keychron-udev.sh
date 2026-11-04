#!/bin/bash

# Grants the logged-in user access to the Keychron (hidraw) and to the
# STM32 DFU bootloader, so Keychron Launcher (WebHID/WebUSB) works in Chromium.
# The Keychron rule lets any user process read raw keystrokes: remove it when done.
#
# usage: install-keychron-udev.sh [install|remove]

RULES="50-keychron.rules 50-stm32-dfu.rules"
SRC="$HOME/.dotfiles/config/udev"
DST="/etc/udev/rules.d"

case "${1:-install}" in
install)
	for r in $RULES; do sudo cp -i "$SRC/$r" "$DST/"; done
	;;
remove)
	for r in $RULES; do sudo rm -f "$DST/$r"; done
	;;
*)
	echo "usage: $0 [install|remove]" >&2
	exit 1
	;;
esac

sudo udevadm control --reload-rules
sudo udevadm trigger
