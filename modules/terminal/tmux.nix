{ pkgs, ... }:

{
  programs.tmux.enable = true;

  xdg.configFile."tmux/tmux.conf".source =
    ../../config/tmux/tmux.conf;
}

