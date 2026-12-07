{ config, pkgs, ... }:
{
  networking.hostName = "SmoxPC"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;
  networking.enableIPv6 = true;

  # Mullvad is networking, right?
  services.mullvad-vpn.enable = true;
  services.mullvad-vpn.gui.enable = true;
}
