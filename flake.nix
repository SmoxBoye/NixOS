{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Neovim config + pinned runtime (wraps neovim, git, tree-sitter, gcc, ...).
    # Local checkout: picks up flake changes without a push or a token.
    nvim-config = {
      url = "path:/home/smoxboye/programming/nvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Deltatune
    deltatune.url = "github:jesperls/deltatune-linux"; # Thanks Jesper

    # Cursor
    rose-pine-hyprcursor = {
      url = "github:ndom91/rose-pine-hyprcursor";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.hyprlang.follows = "nixpkgs";
    };

    # Solar but actually updated to the latest version unlike the nixpkg
    # solaar = {
    #   # url = "https://flakehub.com/f/Svenum/Solaar-Flake/*.tar.gz"; # For latest stable version
    #   url = "https://flakehub.com/f/Svenum/Solaar-Flake/0.1.7.tar.gz"; # uncomment line for solaar version 1.1.19
    #   # url = "github:Svenum/Solaar-Flake/main"; # Uncomment line for latest unstable version
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    myna = {
      url = "github:smoxboye/myna";
      inputs.nixpkgs.follows = "nixpkgs";
      # inputs.quickshell.follows = "quickshell"; # or add quickshell to your inputs if not already
    };

    hyprscreenshot = {
      url = "github:hyprwm/hyprscreenshot";
      inputs.nixpkgs.follows = "nixpkgs";
    };


    nixpkgs-vs.url = "github:NixOS/nixpkgs/pull/512160/head";

    # nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    # Switched to Vesktop (see modules/home-manager/vesktop.nix).
    # nixcord.url = "github:FlameFlag/nixcord";

    # pangu-shell = {
    #   url = "github:jesperls/Pangu-Shell";
    #   inputs.nixpkgs.follows = "nixpkgs";
    #   inputs.home-manager.follows = "home-manager";
    # };
  };
  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      # solaar,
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
            home-manager.backupFileExtension = "hm-backup";
            home-manager.users.smoxboye = import ./home.nix;
            home-manager.extraSpecialArgs = { inherit inputs; };
          }
          # solaar.nixosModules.default
        ];
      };
    };
}
