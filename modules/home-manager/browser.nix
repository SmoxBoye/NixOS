{ config, pkgs, ... }:

{
  # Firefox configuration
  programs.firefox = {
    enable = true;
    configPath = ".mozilla/firefox";
  };
}
