{ pkgs, ... }:

{
  home.packages = [ pkgs.papirus-icon-theme ];

  programs.rofi = {
    enable = true;
    theme = ../../.config/rofi/gruvbox.rasi;
    extraConfig = {
      show-icons = true;
      icon-theme = "Papirus-Dark";
      modi = "drun,run,filebrowser,window";
      sidebar-mode = true;
      display-drun = "󰕰";
      display-run = "";
      display-filebrowser = "";
      display-window = "";
      drun-display-format = "{name}";
    };
  };
}
