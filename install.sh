#!/usr/bin/env bash

set -euo pipefail

# ==========================================
#       Hyprland Installation
# ==========================================

if ! command -v pacman &>/dev/null; then
    echo "Error: This script requires Arch Linux."
    exit 1
fi

if [[ "$EUID" -eq 0 ]]; then
    echo "Run this script as your normal user."
    exit 1
fi

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

echo "=========================================="
echo "   Installing Hyprland Setup"
echo "=========================================="

# ==========================================
# 1. Install packages
# ==========================================

PACKAGES=(
    # Hyprland and session
    hyprland
    uwsm

    # Display manager
    ly

    # Desktop portals
    xdg-desktop-portal-hyprland
    xdg-desktop-portal-gtk

    # Desktop
    waybar
    rofi
    kitty

    # Audio
    rtkit

    # Hyprland utilities
    hyprpaper
    hyprshot
    hyprshutdown
    hyprlock
    hypridle
    hyprsunset
    hyprpicker
    hyprpolkitagent

    # File manager
    superfile

    # System utilities
    fastfetch
    btop
    htop

    # Appearance
    ttf-jetbrains-mono-nerd
    nwg-look
    gnome-themes-extra

    # Other utilities
    udiskie

    # Applications
    firefox
    thunderbird
    imv
    mpv
)

echo ""
echo "Installing packages..."

sudo pacman -Syu --needed --noconfirm "${PACKAGES[@]}"

# ==========================================
# 2. Backup existing configuration
# ==========================================

if [[ -d "$HOME/.config" ]]; then
    BACKUP="$HOME/.config.backup-$(date +%Y%m%d-%H%M%S)"

    echo ""
    echo "Backing up existing configuration..."
    cp -a "$HOME/.config" "$BACKUP"

    echo "Backup created at: $BACKUP"
fi

# ==========================================
# 3. Restore configuration
# ==========================================

echo ""
echo "Restoring configuration..."

mkdir -p "$HOME/.config"

if [[ -d "$SCRIPT_DIR/config" ]]; then
    cp -a "$SCRIPT_DIR/config/." "$HOME/.config/"
else
    echo "Warning: config folder not found."
fi

# ==========================================
# Enable services
# ==========================================

echo ""
echo "Configuring services..."

# Ly Display Manager (TTY2)
sudo systemctl enable ly@tty2.service
sudo systemctl disable getty@tty2.service

# Desktop portals
systemctl --user enable xdg-desktop-portal-gtk.service

# Real-time Kit
sudo systemctl enable rtkit-daemon.service

# Hyprland Polkit Agent
systemctl --user enable hyprpolkitagent.service

echo "Services configured."

# ==========================================
# 4. Restore custom scripts
# ==========================================

echo ""
echo "Restoring custom scripts..."

if [[ -d "$SCRIPT_DIR/sh" ]]; then
    mkdir -p "$HOME/.local/share/hyprland-scripts"

    cp -a "$SCRIPT_DIR/sh/." \
        "$HOME/.local/share/hyprland-scripts/"

    find "$HOME/.local/share/hyprland-scripts" \
        -type f -name "*.sh" -exec chmod +x {} \;
fi

# ==========================================
# 5. Finished
# ==========================================

echo ""
echo "=========================================="
echo "       Installation completed!"
echo "=========================================="

echo ""
echo "Packages installed."
echo "Configuration restored."
echo "Custom scripts copied."

echo ""
echo "Review your Hyprland configuration"
echo "before starting your session."

echo ""

