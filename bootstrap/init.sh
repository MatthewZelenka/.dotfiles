#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Git
"$SCRIPT_DIR/install-git.sh"

# AUR helper
"$SCRIPT_DIR/install-yay.sh"

# Nix
"$SCRIPT_DIR/install-nix.sh"
