{ pkgs, ... }:

{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "bar-rebuild";
      runtimeInputs = [ pkgs.eww pkgs.home-manager pkgs.coreutils ];

      text = ''
        if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
          echo "Usage: bar-rebuild <ubuntu|nixos> [dotfiles-directory]" >&2
          exit 1
        fi

        target="$1"
        repo=$(realpath "''${2:-$PWD}")

        if [ ! -f "$repo/flake.nix" ]; then
          echo "No flake.nix found in $repo" >&2
          exit 1
        fi

        # Select the appropriate rebuild command.
        case "$target" in
          ubuntu)
            rebuild=(home-manager switch)
            ;;
          nixos)
            rebuild=(sudo nixos-rebuild switch)
            ;;
          *)
            echo "Unknown target: $target" >&2
            exit 1
            ;;
        esac

        # Stop the daemon before its configuration path changes.
        if eww ping >/dev/null 2>&1; then
          eww kill
        fi

        status=0
        "''${rebuild[@]}" --flake "path:$repo#$target" || status=$?

        # Restart the bar even if activation failed.
        if ! eww daemon || ! eww open bar; then
          echo "Failed to restart the Eww bar" >&2
          exit 1
        fi

        exit "$status"
      '';
    })
  ];
}
