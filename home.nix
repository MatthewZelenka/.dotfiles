{ config, pkgs, ... }:

{
  imports = [
    ./modules/editor/neovim.nix
    ./modules/terminal/tmux.nix
    ./modules/dev-tools.nix
  ];

  home.username = "matthew";
  home.homeDirectory = "/home/matthew";

  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}
