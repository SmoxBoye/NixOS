{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Deltatune
    deltatune.url = "github:jesperls/deltatune-linux"; # Thanks Jesper

    # Cursor
    rose-pine-hyprcursor = {
      url = "github:ndom91/rose-pine-hyprcursor";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.hyprlang.follows = "nixpkgs";
    };

    # Solar but actually updated to the latest version unlike the nixpkg
    solaar = {
      # url = "https://flakehub.com/f/Svenum/Solaar-Flake/*.tar.gz"; # For latest stable version
      url = "https://flakehub.com/f/Svenum/Solaar-Flake/0.1.7.tar.gz"; # uncomment line for solaar version 1.1.19
      # url = "github:Svenum/Solaar-Flake/main"; # Uncomment line for latest unstable version
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprnix = {
      url = "github:hyprwm/hyprnix";
      inputs.aquamarine.url = "github:hyprwm/aquamarine/v0.13.0";
    };

    myna = {
      url = "github:smoxboye/myna";
      inputs.nixpkgs.follows = "nixpkgs";
      # inputs.quickshell.follows = "quickshell"; # or add quickshell to your inputs if not already
    };

    nixpkgs-vs.url = "github:NixOS/nixpkgs/pull/512160/head";

    # nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    nixcord.url = "github:FlameFlag/nixcord";
  };
  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      solaar,
      ...
    }@inputs:
    {
      nixosConfigurations.SmoxPC = nixpkgs.lib.nixosSystem {
        specialArgs = {
          inherit inputs;
        };
        modules = [
          ./hosts/SmoxPC/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.smoxboye = import ./home.nix;
            home-manager.extraSpecialArgs = { inherit inputs; };
          }
          solaar.nixosModules.default
        ];
      };
    };
}
