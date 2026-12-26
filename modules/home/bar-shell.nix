{ config, lib, ... }:

{
  options.nordRig.bar.noctalia.enable =
    lib.mkEnableOption "Noctalia desktop shell and bar";

  config = lib.mkIf config.nordRig.bar.noctalia.enable {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
    };
  };
}
