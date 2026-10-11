{ pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;

    oh-my-zsh = {
      enable = true;
      theme = "robbyrussell";

      plugins = [
        "git"
      ];
    };

    shellAliases = {
      "~" = "cd ~";
      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";

      ls = "eza --group-directories-first";
      his = "history | grep $1";
      du = "du -sh";

      p3 = "python3";
      pi = "python3 -m pip install";
      pp = "python3 -m pip";
      pv = "python3 -m venv";
      pd = "python3 -m pydoc";
      pm = "python3 .";

      nfu = "nix flake update --flake \"$DT/misc/dotfiles\"";
    };

    initContent = ''
      bindkey '^[L' clear-screen

      function svba() {
          if [ -z "$1" ]; then
              if [ -d "venv" ]; then
                  source venv/bin/activate
              elif [ -d ".venv" ]; then
                  source .venv/bin/activate
              else
                  echo "No venv or .venv found"
                  return 1
              fi
          else
              source "$1/bin/activate"
          fi
      }

      function cdir () { mkdir -p "$@" && eval cd "\"\$$#\""; }
    '';
  };
}
