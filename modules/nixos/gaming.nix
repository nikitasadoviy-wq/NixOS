{ config, lib, ... }:

{
  options.dotfile.gaming.enable =
    lib.mkEnableOption "gaming system integration";

  config = lib.mkIf config.dotfile.gaming.enable {
    nixpkgs.config.allowUnfreePredicate = pkg:
      builtins.elem (lib.getName pkg) [
        "steam"
        "steam-unwrapped"
        "steam-original"
        "steam-run"
      ];

    programs.steam.enable = true;
    programs.gamemode.enable = true;
    hardware.steam-hardware.enable = true;
  };
}
