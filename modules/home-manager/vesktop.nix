{ config, ... }:
{
  # Discord rewrites ~/.config/discord/settings.json at runtime (window state,
  # chromium switches, ...), replacing Home Manager's symlink. The next
  # activation then tries to back it up and fails because
  # settings.json.hm-backup already exists. Leave the file to Discord; the
  # package still comes from programs.discord.
  home.file."${config.xdg.configHome}/discord/settings.json".enable = false;

  programs.discord.enable = true;

  # Vesktop is no longer used; base Discord only. Kept commented for reference.
  # programs.vesktop = {
  #   enable = false;
  #   mutableSettings = true;
  #
  #   settings = {
  #     discordBranch = "stable";
  #     minimizeToTray = true;
  #     tray = true;
  #     arRPC = true;
  #     checkUpdates = false;
  #     appBadge = false;
  #     customTitleBar = true;
  #     hardwareAcceleration = true;
  #     # NVIDIA: nvidia-vaapi-driver stalls Chromium's VA-API video decoder.
  #     hardwareVideoAcceleration = false;
  #   };
  #
  #   vencord = {
  #     mutableSettings = true;
  #     useSystem = true;
  #     settings = {
  #       autoUpdate = false;
  #       autoUpdateNotification = false;
  #       notifyAboutUpdates = false;
  #       plugins = {
  #         BetterGifPicker.enabled = true;
  #         BiggerStreamPreview.enabled = true;
  #         ClearURLs.enabled = true;
  #         CrashHandler = {
  #           enabled = true;
  #           attemptToPreventCrashes = true;
  #           attemptToNavigateToHome = false;
  #         };
  #         OnePingPerDM.enabled = true;
  #         ShikiCodeblocks.enabled = true;
  #         WhoReacted.enabled = true;
  #         VolumeBooster = {
  #           enabled = true;
  #           multiplier = 2;
  #         };
  #         VoiceMessages.enabled = true;
  #         NoTypingAnimation.enabled = true;
  #         SendTimestamps.enabled = true;
  #         # Needed for outgoing screenshare on Wayland.
  #         WebScreenShareFixes.enabled = true;
  #       };
  #     };
  #   };
  # };
}
