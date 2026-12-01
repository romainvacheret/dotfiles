{ pkgs, ... }:

{
  home.packages = with pkgs; [
    eww
    jq
    pulseaudio
    nerd-fonts.symbols-only
    networkmanagerapplet
    iproute2
    xkb-switch
  ];

  fonts.fontconfig.enable = true;

  home.file.".config/eww" = {
    source = ../../.config/eww;
  };
}
