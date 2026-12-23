#!/bin/sh
# Install Patrick Forge SilentSDDM config. Run with sudo.
set -e
THEME=/usr/share/sddm/themes/silent
DIR="$(dirname "$0")"
install -m 644 "$DIR/patrick-forge.conf" "$THEME/configs/patrick-forge.conf"
install -m 644 "/home/jpatrick5402/.dotfiles/pictures/patrick-forge-wallpaper.png" "$THEME/backgrounds/patrick-forge.png"
cp "$THEME/metadata.desktop" "$THEME/metadata.desktop.bak"
sed -i 's|^ConfigFile=.*|ConfigFile=configs/patrick-forge.conf|' "$THEME/metadata.desktop"
grep '^ConfigFile=' "$THEME/metadata.desktop"
echo "Installed. Log out to test. Rollback: sudo cp $THEME/metadata.desktop.bak $THEME/metadata.desktop"
