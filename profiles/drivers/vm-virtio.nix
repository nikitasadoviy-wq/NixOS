{ config, lib, ... }:

{
  config = lib.mkIf (config.nordRig.drivers.profile == "vm-virtio") {
    boot.initrd.availableKernelModules = lib.mkDefault [
      "virtio_pci"
      "virtio_blk"
      "virtio_scsi"
      "virtio_net"
      "virtio_gpu"
    ];

    boot.kernelModules = lib.mkDefault [
      "virtio"
      "virtio_balloon"
      "virtio_console"
      "virtio_rng"
    ];

    hardware.graphics.enable = lib.mkDefault true;
  };
}
