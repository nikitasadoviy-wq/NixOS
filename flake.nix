{
  description = "NordRig - modular Nord-themed NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, home-manager, ... }: {
    nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      specialArgs = {
        inherit inputs;
      };

      modules = [
        ./profiles/drivers/default.nix
        home-manager.nixosModules.home-manager

        ({ pkgs, ... }: {
          networking.hostName = "nord-vm";
          networking.networkmanager.enable = true;

          time.timeZone = "Europe/Prague";
          i18n.defaultLocale = "en_US.UTF-8";

          users.users.nixos = {
            isNormalUser = true;
            description = "NixOS user";
            extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
            initialPassword = "nixos";
            shell = pkgs.zsh;
          };

          programs.zsh.enable = true;
          security.sudo.wheelNeedsPassword = false;

          boot.loader.systemd-boot.enable = true;
          boot.loader.efi.canTouchEfiVariables = false;

          fileSystems."/" = {
            device = "/dev/disk/by-label/nixos";
            fsType = "ext4";
          };

          hardware.graphics.enable = true;

          programs.hyprland.enable = true;
          security.polkit.enable = true;

          xdg.portal = {
            enable = true;
            extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];
          };

          services.greetd = {
            enable = true;
            settings.default_session = {
              command = "${pkgs.tuigreet}/bin/tuigreet --cmd Hyprland";
              user = "greeter";
            };
          };

          services.pipewire = {
            enable = true;
            alsa.enable = true;
            alsa.support32Bit = true;
            pulse.enable = true;
          };

          fonts.packages = [
            pkgs.nerd-fonts.jetbrains-mono
          ];

          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;

            users.nixos = {
              imports = [
                ./modules/home/default.nix
              ];

              nordRig.terminal.ghostty.enable = true;
              nordRig.wm.hyprland.enable = true;
              nordRig.shell.zsh.enable = true;
              nordRig.bar.noctalia.enable = true;

              home.username = "nixos";
              home.homeDirectory = "/home/nixos";
              home.stateVersion = "26.11";
            };
          };

          system.stateVersion = "26.11";
        })
      ];
    };
  };
}
