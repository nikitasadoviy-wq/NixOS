{ config, lib, pkgs, ... }:

{
  options.dotfile.desktop.enable =
    lib.mkEnableOption "Hyprland desktop environment";

  config = lib.mkIf config.dotfile.desktop.enable {
    hardware.graphics.enable = true;

    programs.hyprland.enable = true;
    services.displayManager.sddm.enable = true;

    xdg.portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];
    };
  };
}
