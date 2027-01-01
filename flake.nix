# flake.nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    awww.url = "git+https://codeberg.org/LGFae/awww";
    catppuccin.url = "github:catppuccin/nix";
    niri.url = "github:niri-wm/niri";
    pineconemc = {
      url = "github:ElyPrismLauncher/Launcher";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake/beta";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    neovim-nightly-overlay.url = "github:nix-community/neovim-nightly-overlay";
  };

  outputs =
    {
      nixpkgs,
      catppuccin,
      home-manager,
      ...
    }@inputs:
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        specialArgs = {
          inherit inputs;
        };
        modules = [
          ({ ... }: {
            nixpkgs.overlays = [
              (final: prev: {
                limine = prev.limine.overrideAttrs {
                  version = "12.13.0";
                  src = final.fetchurl {
                    url = "https://github.com/Limine-Bootloader/Limine/releases/download/v12.13.0/limine-12.13.0.tar.gz";
                    hash = "sha256-yK5RuHITIvPnmN8AH26fVFE18ibVoo0194Du6Bx72Vo=";
                  };
                };
              })
              (final: prev: {
                osu-lazer-bin = prev.osu-lazer-bin.overrideAttrs {
                  version = "2026.1231.0-lazer";
                  src = final.fetchurl {
                    url = "https://github.com/ppy/osu/releases/download/2026.1231.0-lazer/osu.AppImage";
                    hash = "sha256:101d7fcf15445be403300664c9e5b27d298581ad2f4cd923999445363734e0da";
                  };
                };
              })
            ];
          })
          ./configuration.nix
          { nixpkgs.hostPlatform = "x86_64-linux"; }
          catppuccin.nixosModules.catppuccin
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.users.bopsifox = import ./home-manager/home.nix;
            home-manager.extraSpecialArgs = {
              inherit inputs;
            };
          }
        ];
      };
    };
}
