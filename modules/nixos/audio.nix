{ config, lib, ... }:

{
  options.dotfile.audio.enable =
    lib.mkEnableOption "PipeWire audio stack";

  config = lib.mkIf config.dotfile.audio.enable {
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };

    security.rtkit.enable = true;
  };
}
