{ config, lib, pkgs, ... }:

{
  options.dotfile.software.base.enable =
    lib.mkEnableOption "dotfile base command-line software";

  config = lib.mkIf config.dotfile.software.base.enable {
    environment.systemPackages = with pkgs; [
      fastfetch
      eza
      bat
      fzf
      nh
      ripgrep
      fd
      btop
      git
      neovim
    ];
  };
}
