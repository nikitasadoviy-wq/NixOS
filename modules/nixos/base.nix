{ config, lib, ... }:

{
  options.dotfile.system.enable =
    lib.mkEnableOption "dotfile base system settings";

  config = lib.mkIf config.dotfile.system.enable {
    networking.networkmanager.enable = lib.mkDefault true;
    time.timeZone = lib.mkDefault "Europe/Prague";
    i18n.defaultLocale = lib.mkDefault "en_US.UTF-8";

    services.dbus.enable = true;
    security.polkit.enable = true;
    programs.zsh.enable = true;
    networking.firewall.enable = lib.mkDefault true;
  };
}
