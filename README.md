1. Apply your Nix configuration

nix flake lock

From your dotfiles directory:
bash

cd ~/dotfiles

home-manager switch --flake .#YOUR_USERNAME

If you haven't installed the home-manager command yet, use:
bash

nix run github:nix-community/home-manager -- switch --flake .#YOUR_USERNAME


