#!/usr/bin/env bash

set -euo pipefail

# Check if running on Arch (pacman available)
if ! command -v pacman &>/dev/null; then
    echo "Arch Linux package manager (pacman) not found."
    exit 1
fi

# Check if yay is already installed
if command -v yay &>/dev/null; then
    echo "yay is already installed."
    exit 0
fi

# Install dependencies
sudo pacman -S --needed git base-devel

# Clone and build yay
tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

git clone https://aur.archlinux.org/yay.git "$tmp_dir/yay"

cd "$tmp_dir/yay"
makepkg -si

echo "yay installed successfully."
