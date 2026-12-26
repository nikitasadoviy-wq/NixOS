{ config, lib, ... }:

{
  options.nordRig.wm.hyprland.enable =
    lib.mkEnableOption "Hyprland window manager configuration";

  config = lib.mkIf config.nordRig.wm.hyprland.enable {
    wayland.windowManager.hyprland = {
      enable = true;

      settings = {
        "$mod" = "SUPER";

        bind = [
          "$mod, RETURN, exec, ghostty"
          "$mod, Q, killactive,"
          "$mod, M, exit,"
        ];
      };
    };
  };
}
