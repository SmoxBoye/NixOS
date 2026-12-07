{ config, pkgs, ... }:
{
  programs.nh = {
    enable = true;
    clean.enable = false;
    clean.extraArgs = "--keep-since 7d --keep 5 --optimise";
    flake = "/home/smoxboye/myflake";
  };
}
