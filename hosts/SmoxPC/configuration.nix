# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{
  config,
  pkgs,
  lib,
  ...
}:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ../../modules/nixos/core/nix.nix
    ../../modules/nixos/core/boot.nix
    ../../modules/nixos/core/network.nix
    ../../modules/nixos/core/locale.nix
    ../../modules/nixos/graphics.nix
    ../../modules/nixos/gaming.nix
    ../../modules/nixos/development.nix
    ../../modules/nixos/hyprland.nix
    ../../modules/nixos/vintagestory-pr.nix
    # ../../modules/nixos/pangu.nix
  ];

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  #services.xserver.enable = true;

  # # Enable SDDM with Wayland support for Hyprland
  # services.displayManager.sddm = {
  #   enable = true;
  #   wayland.enable = true;
  # };

  # services.getty.autologinUser = "smoxboye";
  systemd.services."getty@tty1" = {
    overrideStrategy = "asDropin";
    serviceConfig.ExecStart = [
      ""
      "@${pkgs.util-linux}/sbin/agetty agetty --autologin smoxboye --noclear %I $TERM"
    ];
  };

  # Ensure Hyprland session is available in SDDM
  # services.displayManager.defaultSession = "hyprland";

  # Configure XDG portals for Wayland
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
    config = {
      common = {
        default = [
          "hyprland"
          "gtk"
        ];
        "org.freedesktop.impl.portal.OpenURI" = [
          "gtk"
        ];
      };
    };
  };

  # Wayland environment variables
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_TYPE = "wayland";
    XDG_SESSION_DESKTOP = "Hyprland";
    # NVIDIA Wayland specific
    GBM_BACKEND = "nvidia-drm";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    LIBVA_DRIVER_NAME = "nvidia";
    __GL_GSYNC_ALLOWED = "1";
    __GL_VRR_ALLOWED = "1";
    WLR_DRM_NO_ATOMIC = "1";
    # Hyprland
    # WLR_NO_HARDWARE_CURSORS = "1";
    XCURSOR_THEME = "rose-pine-hyprcursor";
    XCURSOR_SIZE = 32;
  };

  # Enable CUPS to print documents.
  services.printing.enable = false; # i don't own a printer lmao

  # Battery/power reporting (wireplumber was failing to read UPower).
  services.upower.enable = true;

  # Prevents "Activation request for 'org.freedesktop.resolve1' failed" and
  # gives NetworkManager a caching DNS resolver.
  services.resolved.enable = true;

  # The power-profiles-daemon package was installed without its service.
  services.power-profiles-daemon.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # wireplumber.enable = true;
    extraConfig.pipewire = {
      "98-crackling-fix" = {
        "context.properties" = {
          "default.clock.quantum" = 1024;
          "default.clock.min-quantum" = 1024;
          "default.clock.max-quantum" = 8192;
        };
      };
    };
    # If you want to use JACK applications, uncomment this
    # jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };
  # hardware.alsa.enablePersistence = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Add NTFS support
  #boot.supportedFilesystems = [ "ntfs" ];

  fileSystems =
    let
      ntfs-drives = [
        "/home/smoxboye/mnt/2tbnvme"
        "/home/smoxboye/mnt/window"
      ];
    in
    lib.genAttrs ntfs-drives (path: {
      options = [
        "uid=1000" # REPLACE "$UID" WITH YOUR ACTUAL UID!
        # "nofail"
      ];
    });

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.smoxboye = {
    isNormalUser = true;
    description = "Simon";
    extraGroups = [
      "networkmanager"
      "wheel"
      "video" # Needed for brightness control and screen capture
      "input" # Needed for input device access in Wayland
      "kvm" # Android Studio
    ];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.settings = {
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

  services.flatpak.enable = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    # System utilities
    comma
    #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    #  wget
  ];

  programs.nix-index.enable = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

}
