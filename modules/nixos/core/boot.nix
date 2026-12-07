{
  config,
  pkgs,
  inputs,
  ...
}:
{
  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # https://wiki.nixos.org/wiki/OBS_Studio
  # boot.extraModulePackages = with config.boot.kernelPackages; [
  #   v4l2loopback
  # ];
  boot.kernelModules = [
    # "v4l2loopback"
    "ntsync"
  ];
  # boot.extraModprobeConfig = ''
  #   options v4l2loopback devices=1 video_nr=1 card_label="OBS Cam" exclusive_caps=1
  # '';
  # Load NVIDIA early so the DRM device exists before the Hyprland session
  # starts. Otherwise Hyprland only finds simpledrm's temporary card0 and
  # aborts in initServer ("Found no gpus to use, cannot continue").
  boot.initrd.kernelModules = [
    "nvidia"
    "nvidia_modeset"
    "nvidia_uvm"
    "nvidia_drm"
  ];
  boot.kernelParams = [
    "nvidia_drm.modeset=1"
    "nvidia_drm.fbdev=1"
    "initcall_blacklist=simpledrm_platform_driver_init"
  ];
  security.polkit.enable = true;

  boot.blacklistedKernelModules = [ "iwlwifi" ]; # Disable wifi

  # Use latest kernel.
  # nixpkgs.overlays = [ inputs.nix-cachyos-kernel.overlays.pinned ];
  # boot.kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest-lto-x86_64-v3;
  boot.kernelPackages = pkgs.linuxKernel.packages.linux_7_3;
}
