{
  config,
  pkgs,
  inputs,
  ...
}:
{
  programs.hyprland = {
    enable = true;
  };

  # Essential system packages for Hyprland and Wayland
  environment.systemPackages = with pkgs; [
    hyprcursor
    inputs.rose-pine-hyprcursor.packages.${pkgs.stdenv.hostPlatform.system}.default
    hyprlang
    hyprshutdown
    inputs.hyprscreenshot.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  # Font configuration for proper text rendering
  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [
      noto-fonts # Font family for proper text rendering
      font-awesome
    ];
    fontconfig = {
      defaultFonts = {
        serif = [ "Noto Serif" ];
        sansSerif = [ "Noto Sans" ];
        monospace = [ "Noto Sans Mono" ];
      };
    };
  };

  # For mounting usbs and stuff: https://wiki.nixos.org/wiki/USB_storage_devices
  services.udisks2.enable = true;
}
