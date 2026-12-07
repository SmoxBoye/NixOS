{ config, pkgs, ... }:
{
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    substituters = [
      # "https://attic.xuyh0120.win/lantian"
      "https://hyprland.cachix.org"
      "https://cache.nixos-cuda.org"
    ];
    # trusted-substituters = [
    #   "https://hyprland.cachix.org"
    #   "https://attic.xuyh0120.win/lantian"
    #   "https://cache.garnix.io"
    # ];
    trusted-public-keys = [
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
      # "lantian:EeAUQ+W+6r7EtwnmYjeVwx5kOGEBpjlBfPlzGlTNvHc="
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
    ];
  };

  programs.nh = {
    enable = true;
    clean.enable = false;
    clean.extraArgs = "--keep-since 7d --keep 5 --optimise";
    flake = "/home/smoxboye/myflake";
  };

  programs.nix-index.enable = true;
}
