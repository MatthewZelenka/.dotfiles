{ config, pkgs, ... }:

{
  imports = [
    ./modules/editor/neovim.nix
  ];

  home.username = "matthew";
  home.homeDirectory = "/home/matthew";

  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}
