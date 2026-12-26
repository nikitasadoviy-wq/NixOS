# Continuous integration

The `NixOS CI` workflow runs on pushes to `main` and `feature/**`, pull
requests, and manual dispatch.

For the `base` host it:

1. Checks the flake outputs with `nix flake check`.
2. Evaluates the base NixOS system name.
3. Runs `scripts/check-base-packages.sh` to verify the required base CLI
   packages are present in `environment.systemPackages`.
4. Builds `nixosConfigurations.base.config.system.build.toplevel`.

This builds and validates the NixOS system closure. It does **not** boot a
virtual machine or install NixOS onto the GitHub runner. A QEMU boot test can
be added separately once the base system and VM test environment are stable.
