{ ... }:

{
  imports = [
    ../../home/common.nix
    ../../home/modules/folder-paths.nix
    ../../home/modules/desktop-apps.nix
    ../../home/modules/i3.nix
    ../../home/modules/eww.nix
    ../../home/modules/eww-rebuild.nix
    ../../home/modules/rofi.nix
    ../../home/modules/thunar.nix
  ];


  programs.zsh.shellAliases = {
    nrs = "sudo nixos-rebuild switch --flake \"$DT/misc/dotfiles#nixos\"";
    nrb = "sudo nixos-rebuild boot --flake \"$DT/misc/dotfiles#nixos\"";
    nrt = "sudo nixos-rebuild test --flake \"$DT/misc/dotfiles#nixos\"";
    nbuild = "sudo nixos-rebuild build --flake \"$DT/misc/dotfiles#nixos\"";
  };

  home.username = "romain";
  home.homeDirectory = "/home/romain";
  home.stateVersion = "24.11";
}
