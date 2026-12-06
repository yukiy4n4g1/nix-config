{
  description = "A simple NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";

    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager-unstable = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
    };

    herdr-nix = {
      url = "github:herdrdev/herdr-nix";
    };
  };

  outputs = inputs@{ nixpkgs, nixpkgs-unstable, home-manager, home-manager-unstable, nixos-wsl, ... }: {

    nixosConfigurations =  {
      x1 = nixpkgs-unstable.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/x1/configuration.nix

          home-manager.nixosModules.home-manager {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.extraSpecialArgs = {
              inherit inputs;
            };

            home-manager.users.yukiy4n4g1 = (
              import ./modules/home-manager/x1.nix
            );
          }
        ];
      };

      dell = let 
        pkgs-unstable = import nixpkgs-unstable {
          system = "x86_64-linux";
          config.allowUnfree = true;
        };
      in nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/dell-inspiron/configuration.nix
          
          home-manager.nixosModules.home-manager {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = {
              inherit inputs;
              inherit pkgs-unstable;
            };
            
            home-manager.users.yukiy4n4g1 = (
              import ./modules/home-manager/dell.nix { inherit inputs pkgs-unstable; }
            );
          }
        ];
      };

      wsl = nixpkgs-unstable.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          nixos-wsl.nixosModules.default {
            system.stateVersion = "26.05";
            wsl.enable = true;
            wsl.defaultUser = "yukiy4n4g1";
          }
          ./hosts/wsl/configuration.nix

          home-manager-unstable.nixosModules.home-manager {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = {
              inherit inputs;
            };

            home-manager.users.yukiy4n4g1 = import ./modules/home-manager/wsl.nix;
          }
        ];
      };
    };

    homeConfigurations = {
      pop = home-manager-unstable.lib.homeManagerConfiguration {
        pkgs = nixpkgs-unstable.legacyPackages.x86_64-linux;
        modules = [
          ./modules/home-manager/home.nix
          ./modules/home-manager/gui/base.nix
        ];
      };

      darwin = home-manager-unstable.lib.homeManagerConfiguration {
        pkgs = nixpkgs-unstable.legacyPackages.aarch64-darwin;
        extraSpecialArgs = {
          inherit inputs;
          pkgs-unstable = nixpkgs-unstable;
        };
        modules = [
          ./modules/home-manager/darwin.nix
        ];
      };
    };
  };
}
