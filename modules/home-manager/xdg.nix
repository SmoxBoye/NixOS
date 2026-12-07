{ config, lib, ... }:

let
  browserTypes = [
    "text/html"
    "application/xhtml+xml"
    "x-scheme-handler/http"
    "x-scheme-handler/https"
    "x-scheme-handler/about"
    "x-scheme-handler/unknown"
    "x-scheme-handler/chrome"
    "x-scheme-handler/ftp"
  ];

  editorTypes = [
    "text/x-readme"
    "text/markdown"
    "text/x-markdown"
    "text/x-python"
    "text/x-shellscript"
    "text/x-csrc"
    "text/x-chdr"
    "text/x-c++src"
    "text/x-c++hdr"
    "text/javascript"
    "text/css"
    "text/xml"
    "application/xml"
    "application/json"
    "application/x-yaml"
    "text/x-yaml"
    "application/x-shellscript"
  ];

  textEditorTypes = [
    "text/plain"
    "text/x-log"
    "application/x-desktop"
  ];

  imageTypes = [
    "image/jpeg"
    "image/jpg"
    "image/png"
    "image/gif"
    "image/webp"
    "image/svg+xml"
    "image/bmp"
    "image/tiff"
  ];

  pdfTypes = [
    "application/pdf"
    "application/postscript"
  ];

  assign = types: desktopFile: lib.genAttrs types (_: desktopFile);

  homeDir = config.home.homeDirectory;
in
{
  xdg = {
    enable = true;

    userDirs = {
      enable = true;
      createDirectories = true;
      # Pin legacy behavior (sets XDG_* session vars); upstream default flips to false on 26.05.
      setSessionVariables = true;
      desktop = "${homeDir}/Desktop";
      documents = "${homeDir}/Documents";
      download = "${homeDir}/Downloads";
      music = "${homeDir}/Music";
      pictures = "${homeDir}/Pictures";
      publicShare = "${homeDir}/Public";
      templates = "${homeDir}/Templates";
      videos = "${homeDir}/Videos";
      extraConfig = {
        SCREENSHOTS = "${homeDir}/Pictures/Screenshots";
        WALLPAPERS = "${homeDir}/Pictures/Wallpapers";
        PROJECTS = "${homeDir}/Projects";
        GAMES = "${homeDir}/Games";
      };
    };
  };

  home.file = {
    "Pictures/Screenshots/.keep".text = "";
    "Pictures/Wallpapers/.keep".text = "";
    "Projects/.keep".text = "";
    "Games/.keep".text = "";
  };

  xdg.mimeApps = {
    enable = true;

    defaultApplications =
      assign browserTypes "firefox.desktop"
      // assign imageTypes "firefox.desktop"
      // assign editorTypes "Helix.desktop"
      // assign textEditorTypes "Helix.desktop"
      // assign pdfTypes "firefox.desktop"
      // {
        "inode/directory" = "org.kde.dolphin.desktop";
        "x-scheme-handler/terminal" = "kitty.desktop";
        "application/x-terminal-emulator" = "kitty.desktop";
        # Preserved from your pre-existing mimeapps.list so HM managing
        # the file doesn't drop them.
        "x-scheme-handler/discord" = "vesktop.desktop";
        "x-scheme-handler/sgnl" = "signal.desktop";
        "x-scheme-handler/signalcaptcha" = "signal.desktop";
        "x-scheme-handler/ror2mm" = "r2modman.desktop";
      };

    associations.added =
      assign browserTypes "firefox.desktop"
      // assign [
        "application/x-extension-htm"
        "application/x-extension-html"
        "application/x-extension-shtml"
        "application/x-extension-xhtml"
        "application/x-extension-xht"
      ] "firefox.desktop";
  };

  home.sessionVariables = {
    BROWSER = "firefox";
    DEFAULT_BROWSER = "firefox";
    TERMINAL = "kitty";
  };

  xdg.configFile."xfce4/helpers.rc".text = ''
    TerminalEmulator=kitty
    TerminalEmulatorDismissed=true
  '';
}
