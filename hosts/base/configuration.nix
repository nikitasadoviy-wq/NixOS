{ ... }:

{
  dotfile.system.enable = true;
  dotfile.software.base.enable = true;

  # CI builds a container-style NixOS system. This is not a deployable
  # machine profile and does not contain disk, user, or bootloader settings.
  boot.isContainer = true;

  fileSystems."/" = {
    device = "none";
    fsType = "tmpfs";
    options = [ "mode=0755" ];
  };

  networking.hostName = "dotfile-base-ci";
  system.stateVersion = "26.11";
}
