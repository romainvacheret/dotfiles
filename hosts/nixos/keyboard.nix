{ ... }:

{
  services.keyd = {
    enable = true;

    keyboards.logitech-mx-mini = {
      ids = [ "046d:b36d:4bfd51ee" ];

      settings.main = {
        # Mac modifier keys -> PC modifiers
        leftalt = "layer(meta)";       # Left Option -> Super
        leftmeta = "layer(alt)";       # Left Command -> Alt
        rightmeta = "layer(altgr)";    # Right Command -> AltGr
        rightalt = "layer(control)";   # Right Option -> Ctrl

        # Swap ² and <> keys
        "102nd" = "grave";
        "grave" = "102nd";
      };
    };
  };
}
