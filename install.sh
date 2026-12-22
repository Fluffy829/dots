#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing packages..."
sudo pacman -S --needed --noconfirm fish starship fastfetch foot ttf-jetbrains-mono-nerd git-lfs

git lfs pull

echo "Creating directories..."
mkdir -p ~/.config/{hypr,quickshell,fish,starship,foot/themes,fastfetch,systemd/user} ~/.local/bin

echo "Copying configs..."
cp -r "$DIR/hypr/"* ~/.config/hypr/
cp "$DIR/quickshell/shell.qml" ~/.config/quickshell/
cp "$DIR/fish/config.fish" ~/.config/fish/
cp "$DIR/starship/starship.toml" ~/.config/
cp "$DIR/foot/foot.ini" "$DIR/foot/current-theme.ini" ~/.config/foot/
cp "$DIR/foot/themes/"* ~/.config/foot/themes/
cp "$DIR/fastfetch/config.jsonc" ~/.config/fastfetch/
cp "$DIR/systemd/"* ~/.config/systemd/user/
cp "$DIR/bin/foot-hourly-theme.sh" ~/.local/bin/
chmod +x ~/.local/bin/foot-hourly-theme.sh

echo "Enabling hourly theme timer & Fish shell..."
systemctl --user daemon-reload
systemctl --user enable --now foot-theme.timer
if [ "$SHELL" != "/usr/bin/fish" ]; then
    sudo chsh -s /usr/bin/fish "$USER"
fi

mkdir -p ~/Pictures
cp -r "$DIR/Pictures/Wallpapers_Video" ~/Pictures/

echo "Done! Log out or reboot to start your configured environment."
