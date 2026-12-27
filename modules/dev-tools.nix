{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Language servers
    lua-language-server
    rust-analyzer
    pyright
    tinymist
    clang-tools
    jdt-language-server
  ];
}
