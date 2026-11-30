{ pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "bar-rebuild";
      runtimeInputs = [ pkgs.eww pkgs.home-manager pkgs.coreutils ];
      text = ''
        if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
          echo "Usage: bar-rebuild <home-manager-target> [dotfiles-directory]" >&2
          exit 1
        fi

        target="$1"
        repo=$(realpath "''${2:-$PWD}")
        if [ ! -f "$repo/flake.nix" ]; then
          echo "No flake.nix found in $repo" >&2
          exit 1
        fi

        # Stop the daemon before Home Manager changes its configuration path.
        if eww ping >/dev/null 2>&1; then
          eww kill
        fi

        status=0
        home-manager switch --flake "path:$repo#$target" || status=$?

        # Restart the bar even if activation failed, then preserve its status.
        if ! eww daemon || ! eww open bar; then
          echo "Failed to restart the Eww bar" >&2
          exit 1
        fi
        exit "$status"
      '';
    })
  ];
}
