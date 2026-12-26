# Dotfiles

Personal Arch Linux configuration managed with Nix Flakes and Home Manager.

## Initial Setup

### 1. Clone repository

```sh
git clone <REPOSITORY_URL> ~/.dotfiles
cd ~/.dotfiles
```

### 2. Configure username

Update the username in `flake.nix` and `home.nix`.

### 3. Generate lockfile

```sh
nix flake lock
```

### 4. Apply configuration

First-time installation:

```sh
nix run github:nix-community/home-manager -- switch --flake ~/.dotfiles#YOUR_USERNAME
```

## Common Commands

### Apply configuration changes

After modifying Nix files:

```sh
home-manager switch --flake ~/.dotfiles#YOUR_USERNAME
```

### Update Nix dependencies

```sh
cd ~/.dotfiles
nix flake update
home-manager switch --flake ~/.dotfiles#YOUR_USERNAME
```
