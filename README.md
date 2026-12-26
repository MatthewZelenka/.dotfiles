# Dotfiles

Personal Arch Linux configuration managed with Nix Flakes and Home Manager.

## Initial Setup

### 1. Clone repository

git clone <REPOSITORY_URL> ~/.dotfiles
cd ~/.dotfiles

### 2. Configure username

Update the username in `flake.nix` and `home.nix`.

### 3. Generate lockfile

nix flake lock

### 4. Apply configuration

First-time installation:

nix run github:nix-community/home-manager -- switch --flake ~/.dotfiles#YOUR_USERNAME

## Common Commands

### Apply configuration changes

After modifying Nix files:

home-manager switch --flake ~/.dotfiles#YOUR_USERNAME

### Update Nix dependencies

cd ~/.dotfiles
nix flake update
home-manager switch --flake ~/.dotfiles#YOUR_USERNAME
