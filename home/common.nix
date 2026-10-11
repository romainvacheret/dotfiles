{ pkgs, pkgsUnstable, ... }:

{
  imports = [
    ./modules/git.nix
    ./modules/zsh.nix
  ];

  home.packages = [
    pkgs.eza
    pkgs.lazygit
    pkgsUnstable.neovim
    pkgs.ripgrep
    pkgs.superfile
    pkgs.tokei
    pkgs.tmux
    pkgs.tree
    # Neovim dependencie
    pkgs.nodejs
    pkgs.tree-sitter
    pkgs.gcc
    pkgs.go 
    pkgs.unzip
  ];

  home.file = {
    ".config/ghostty/config" = {
      source = ../.config/ghostty/config;
      force = true;
    };

    ".config/nix/nix.conf" = {
      source = ../.config/nix/nix.conf;
      force = true;
    };

    ".config/nvim" = {
      source = ../.config/nvim;
      force = true;
    };

    ".tmux.conf" = {
      source = ../.tmux.conf;
      force = true;
    };
  };

  programs.home-manager.enable = true;
}
