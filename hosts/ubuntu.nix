{ pkgs, ... }:

{
  imports = [
    ../home/common.nix
    ../home/modules/i3.nix
    ../home/modules/eww.nix
    ../home/modules/eww-rebuild.nix
    ../home/modules/rofi.nix
    ../home/modules/thunar.nix
  ];

  home.username = "romain";
  home.homeDirectory = "/home/romain";

  home.packages = [
    # Keep disabled on Ubuntu because fails with an OpenGL error
    # pkgs.ghostty
    pkgs.i3

    # Required by eww, only needed by Ubuntu
    pkgs.networkmanager
    pkgs.systemd 
  ];

  fonts.fontconfig.enable = true;

  # Preserve Ubuntu's existing browser associations when managing mimeapps.list.
  xdg.mimeApps.defaultApplications = {
    "text/html" = [ "firefox_firefox.desktop" ];
    "x-scheme-handler/http" = [ "firefox_firefox.desktop" ];
    "x-scheme-handler/https" = [ "firefox_firefox.desktop" ];
    "x-scheme-handler/about" = [ "firefox_firefox.desktop" ];
    "x-scheme-handler/unknown" = [ "firefox_firefox.desktop" ];
  };

  home.stateVersion = "24.11";
}
