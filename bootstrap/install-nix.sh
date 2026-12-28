#!/usr/bin/env bash

set -euo pipefail

# Check if pacman is available
if ! command -v pacman &>/dev/null; then
    echo "Arch Linux package manager (pacman) not found."
    exit 1
fi

# Check if Nix is already installed
if command -v nix &>/dev/null; then
    echo "Nix is already installed."
    exit 0
fi

# Install Nix
sudo pacman -S --needed nix

echo "Nix installed successfully."

# Enable and start Nix daemon
sudo systemctl enable --now nix-daemon.service

echo "Nix daemon enabled successfully."

# Enable commands and flakes
grep -q '^experimental-features = .*flakes' /etc/nix/nix.conf || echo 'experimental-features = nix-command flakes' | sudo tee -a /etc/nix/nix.conf
