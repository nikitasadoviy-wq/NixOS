{ config, lib, ... }:

{
  options.nordRig.drivers.profile = lib.mkOption {
    type = lib.types.enum [
      "vm-virtio"
      "amdgpu"
      "nvidia"
      "nvk"
      "intel"
    ];

    default = "vm-virtio";
    description = "The single active hardware driver profile.";
  };

  imports = [
    ./vm-virtio.nix
  ];
}
