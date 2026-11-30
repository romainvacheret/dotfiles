{ pkgs, ... }:

{
  imports = [
    ../home/common.nix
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
    pkgs.eww
    pkgs.jq
    pkgs.pulseaudio # pactl for Eww's audio controls
    pkgs.nerd-fonts.symbols-only
    pkgs.networkmanager # nmcli for network status
    pkgs.networkmanagerapplet # connection editor
    pkgs.iproute2 # identify the interface used by the default route
    pkgs.xkb-switch # active X11 keyboard layout and change events
    pkgs.systemd # loginctl and systemctl for the power menu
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

  home.file.".config/i3/config" = {
    source = ../.config/i3/config;
    force = true;
  };

  home.file.".config/eww" = {
    source = ../.config/eww;
  };

  home.stateVersion = "24.11";
}
