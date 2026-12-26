{
  description = "dotfile - modular, gaming-focused NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, home-manager, ... }:
    let
      hostEntries = builtins.readDir ./hosts;
      hostNames = builtins.filter
        (name:
          hostEntries.${name} == "directory"
          && builtins.pathExists (./hosts + "/${name}/configuration.nix"))
        (builtins.attrNames hostEntries);
    in
    {
      # The installer creates hosts/<hostname>/configuration.nix and the
      # matching hardware-configuration.nix. Only complete hosts are exposed.
      nixosConfigurations = builtins.listToAttrs (map
        (name: {
          inherit name;
          value = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            specialArgs = { inherit inputs; };
            modules = [
              home-manager.nixosModules.home-manager
              ./modules/nixos
              (./hosts + "/${name}/configuration.nix")
            ];
          };
        })
        hostNames);

      nixosModules.default = import ./modules/nixos;
      homeManagerModules.default = import ./modules/home;
    };
}
