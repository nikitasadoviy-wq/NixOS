{ config, lib, pkgs, ... }:

{
  options.nordRig.devTools.enable =
    lib.mkEnableOption "basic development and command-line tools";

  config = lib.mkIf config.nordRig.devTools.enable {
    programs.git = {
      enable = true;
      userName = "NixOS User";
      userEmail = "nixos@example.invalid";
    };

    programs.neovim.enable = true;
    programs.helix.enable = true;

    home.packages = with pkgs; [
      ripgrep
      fd
      jq
    ];
  };
}
