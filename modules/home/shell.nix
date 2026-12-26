{ config, lib, pkgs, ... }:

{
  options.nordRig.shell.zsh.enable =
    lib.mkEnableOption "Zsh shell with Starship prompt";

  config = lib.mkIf config.nordRig.shell.zsh.enable {
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      history = {
        size = 10000;
        save = 10000;
        share = true;
        ignoreDups = true;
        ignoreSpace = true;
      };

      shellAliases = {
        ll = "eza -lah --group-directories-first";
        la = "eza -a";
        ls = "eza --group-directories-first";
        ".." = "cd ..";
        "..." = "cd ../..";
      };
    };

    programs.starship = {
      enable = true;
      enableZshIntegration = true;
    };

    programs.fzf = {
      enable = true;
      enableZshIntegration = true;
    };

    home.packages = with pkgs; [
      eza
      bat
      fzf
      ripgrep
      fd
      jq
      tree
      file
      which
    ];
  };
}
