{ config, ... }:

{
  home.sessionVariables = {
    D = "${config.home.homeDirectory}/Documents";
    DL = "${config.home.homeDirectory}/Downloads";
    DK = "${config.home.homeDirectory}/Desktop";
    DT = "${config.home.homeDirectory}/devt";
    DF = "${config.home.sessionVariables.DT}/misc/dotfiles";
  };
}
