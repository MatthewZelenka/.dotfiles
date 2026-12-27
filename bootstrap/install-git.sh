#!/usr/bin/env bash

set -euo pipefail

# Check if pacman is available
if ! command -v pacman &>/dev/null; then
    echo "Arch Linux package manager (pacman) not found."
    exit 1
fi

# Check if git is already installed
if command -v git &>/dev/null; then
    echo "Git is already installed."
    exit 0
fi

# Install git
sudo pacman -S --needed git

echo "Git installed successfully."
