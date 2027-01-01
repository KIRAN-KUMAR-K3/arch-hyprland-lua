#!/usr/bin/env bash
set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HYPR_DIR="$HOME/.config/hypr"
WAYBAR_DIR="$HOME/.config/waybar"
ROFI_DIR="$HOME/.config/rofi"
ROFI_THEMES_DIR="$HOME/.local/share/rofi/themes"

if [[ $EUID -eq 0 ]]; then
    echo -e "${RED}[ERROR]${NC} Do not run this script as root. It will prompt for sudo when needed."
    exit 1
fi

# 1. Sync clock & update system
echo -e "${GREEN}==>${NC} Enabling NTP time sync and updating system..."
sudo timedatectl set-ntp true
sudo pacman -Syu --noconfirm

# 2. Install base tools & yay (AUR helper)
sudo pacman -S --needed --noconfirm git base-devel

if ! command -v yay &>/dev/null; then
    echo -e "${GREEN}==>${NC} Installing yay (AUR helper)..."
    TMP_YAY="$(mktemp -d)"
    git clone https://aur.archlinux.org/yay.git "$TMP_YAY/yay"
    (cd "$TMP_YAY/yay" && makepkg -si --noconfirm)
    rm -rf "$TMP_YAY"
fi

# 3. Core Hyprland, Audio, Fonts, Apps, Dark Mode & Bluetooth packages
echo -e "${GREEN}==>${NC} Installing official Arch packages..."
PACMAN_PKGS=(
    # Hyprland & Portals
    hyprland
    xdg-desktop-portal-hyprland
    hyprpolkitagent
    waybar
    rofi
    mako
    kitty

    # Audio (PipeWire + GUI)
    pipewire
    wireplumber
    pipewire-audio
    pipewire-pulse
    pipewire-alsa
    pipewire-jack
    pavucontrol

    # Qt / GTK & Dark Mode
    qt5-wayland
    qt6-wayland
    qt6ct
    nwg-look
    gnome-themes-extra

    # Fonts
    noto-fonts
    noto-fonts-cjk
    noto-fonts-emoji
    ttf-jetbrains-mono-nerd

    # Apps & Media Controls
    chromium
    nemo
    imv
    mpv
    brightnessctl
    playerctl

    # Bluetooth & System Utilities
    bluez
    bluez-utils
    bluez-deprecated-tools
    reflector
    man-db
    man-pages
)

sudo pacman -S --needed --noconfirm "${PACMAN_PKGS[@]}"

# Refresh font cache
echo -e "${GREEN}==>${NC} Refreshing font cache..."
fc-cache -fv

# Enable Bluetooth
echo -e "${GREEN}==>${NC} Enabling Bluetooth service..."
sudo systemctl enable --now bluetooth

# 4. AUR packages (Bibata Cursor + Optional Spotify)
echo -e "${GREEN}==>${NC} Installing Bibata cursor theme from AUR..."
yay -S --needed --noconfirm bibata-cursor-theme

read -rp "Install Spotify from AUR? (y/N): " install_spotify
if [[ "$install_spotify" =~ ^[Yy]$ ]]; then
    yay -S --needed --noconfirm spotify
fi

# 5. Optional Display Manager (ly)
read -rp "Install and enable 'ly' TUI display manager on tty2? (y/N): " install_ly
if [[ "$install_ly" =~ ^[Yy]$ ]]; then
    sudo pacman -S --needed --noconfirm ly
    sudo systemctl disable gdm 2>/dev/null || true
    sudo systemctl enable ly@tty2
fi

# 6. Rofi default config + Spotlight Dark theme
echo -e "${GREEN}==>${NC} Setting up Rofi config and Spotlight Dark theme..."
mkdir -p "$ROFI_DIR" "$ROFI_THEMES_DIR"
if [[ ! -f "$ROFI_DIR/config.rasi" ]]; then
    rofi -dump-config > "$ROFI_DIR/config.rasi"
fi

TMP_ROFI="$(mktemp -d)"
git clone --depth=1 https://github.com/lr-tech/rofi-themes-collection.git "$TMP_ROFI/rofi-themes"
cp -f "$TMP_ROFI/rofi-themes/themes/spotlight"* "$ROFI_THEMES_DIR/"
rm -rf "$TMP_ROFI"

if ! grep -q "spotlight-dark" "$ROFI_DIR/config.rasi"; then
    echo '@theme "spotlight-dark"' >> "$ROFI_DIR/config.rasi"
fi

# 7. Backup & symlink Hyprland and Waybar configs
backup_and_link() {
    local src="$1"
    local dst="$2"
    mkdir -p "$(dirname "$dst")"
    if [[ -e "$dst" || -L "$dst" ]]; then
        mv "$dst" "${dst}.bak.$(date +%Y%m%d_%H%M%S)"
    fi
    ln -sf "$src" "$dst"
}

echo -e "${GREEN}==>${NC} Linking Hyprland and Waybar configs..."
backup_and_link "$REPO_DIR/hyprland.lua" "$HYPR_DIR/hyprland.lua"

if [[ -f "$REPO_DIR/waybar/config.jsonc" ]]; then
    backup_and_link "$REPO_DIR/waybar/config.jsonc" "$WAYBAR_DIR/config.jsonc"
fi
if [[ -f "$REPO_DIR/waybar/style.css" ]]; then
    backup_and_link "$REPO_DIR/waybar/style.css" "$WAYBAR_DIR/style.css"
fi

echo -e "${GREEN}==>${NC} Done! Next steps:"
echo "  1. Run 'nwg-look' and select Adwaita-dark + Prefer Dark for GTK apps."
echo "  2. Run 'qt6ct' and choose a dark color scheme for Qt apps."
echo "  3. Reboot or log back into Hyprland."
