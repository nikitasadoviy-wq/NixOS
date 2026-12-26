{ config, lib, ... }:

{
  options.nordRig.terminal.ghostty.enable =
    lib.mkEnableOption "Ghostty terminal";

  config = lib.mkIf config.nordRig.terminal.ghostty.enable {
    programs.ghostty = {
      enable = true;

      settings = {
        theme = "Nord";
        font-family = "JetBrainsMono Nerd Font";
      };
    };
  };
}
