{
  config,
  pkgs,
  ...
}:
{
  wayland.windowManager.hyprland = {
    enable = true;
    # Portal is already managed at the NixOS level (programs.hyprland.enable).
    portalPackage = null;
    xwayland.enable = true;

    systemd = {
      enable = true;
      variables = [ "--all" ];
    };

    configType = "lua";

    settings = {
      # env = [
      #   "HYPRCURSOR_SIZE,32"
      # ];
      # xwayland = {
      #   force_zero_scaling = true;
      # };
      # monitor = [
      #   "DP-3, 2560x1440@120, auto-left, 1.0, vrr, 0"
      #   "HDMI-A-1 ,3840x2160@120, 0x0, 1.0, vrr, 0"
      #   "DP-2 ,1920x1200@60, auto-center-right, 1.0, transform, 1"
      #   ", preferred, auto, 1"
      # ];
    };

    extraConfig = ''
      require("smoxboye.init")
    '';
  };

  xdg.configFile = {
    "hypr/xdph.conf".text = ''
      screencopy {
        allow_token_by_default = true
      }
    '';
  }
  // (
    # dynamically source all files in hyprland/lua
    builtins.listToAttrs (
      map (name: {
        name = "hypr/smoxboye/${name}";
        value = {
          source = ./lua + "/${name}";
        };
      }) (builtins.attrNames (builtins.readDir ./lua))
    )
  );
  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "pidof hyprlock || hyprlock";
        before_sleep_cmd = "loginctl lock-session";
        after_sleep_cmd = "hyprctl dispatch 'hl.dsp.dpms({ action = \"enable\" })'";
      };
      listener = [
        # {
        #   timeout = 300; # 5 min
        #   on-timeout = "loginctl lock-session";
        # }
        {
          timeout = 330; # 5.5 min
          on-timeout = "hyprctl dispatch 'hl.dsp.dpms({ action = \"disable\" })'"; # screen off when timeout has passed
          on-resume = "hyprctl dispatch 'hl.dsp.dpms({ action = \"enable\" })'"; # screen on when activity is detected after timeout has fired.
        }
        # {
        #   timeout = 1800; # 30 min
        #   on-timeout = "systemctl suspend";
        # }
      ];
    };
  };

  services.hyprsunset = {
    enable = true;
    settings = {
      profile = [
        {
          time = "6:00";
          identity = true;
        }
        {
          time = "20:00";
          temperature = 5500;
        }
      ];
    };
  };
  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;

      wallpaper = [
        {
          monitor = "DP-3";
          path = "~/Pictures/Wallpapers/1a8xse74olce1.png";
          fit_mode = "cover";
        }
        {
          monitor = "DP-2";
          path = "~/Pictures/Wallpapers/2lf9aqtcdice1.png";
          fit_mode = "cover";
        }
        {
          monitor = "HDMI-A-1";
          path = "~/Pictures/Wallpapers/1a8xse74olce1.png";
          fit_mode = "cover";
        }
      ];
    };
  };

  services.hyprpolkitagent.enable = true;

  systemd.user.services.hyprpolkitagent = {
    Unit.ConditionEnvironment = "WAYLAND_DISPLAY";
    Service = {
      Restart = "on-failure";
      RestartSec = 2;
      Slice = "session.slice";
      TimeoutStopSec = "5sec";
    };
  };

  programs.hyprlock = {
    enable = true;
    settings = {
      general = {
        hide_cursor = true;
        ignore_empty_input = true;
      };

      animations = {
        enabled = true;
        bezier = "easeOutQuint, 0.22, 1, 0.36, 1";
        animation = [
          "fadeIn, 1, 3, easeOutQuint"
          "fadeOut, 1, 3, easeOutQuint"
        ];
      };

      background = [
        {
          path = "screenshot";
          blur_passes = 3;
          blur_size = 8;
        }
      ];

      input-field = [
        {
          size = "200, 50";
          position = "0, -80";
          monitor = "";
          dots_center = true;
          fade_on_empty = false;
          font_color = "rgb(202, 211, 245)";
          inner_color = "rgb(91, 96, 120)";
          outer_color = "rgb(24, 25, 38)";
          outline_thickness = 5;
          placeholder_text = ''<span foreground="##cad3f5">Password...</span>'';
          shadow_passes = 2;
        }
      ];
    };
  };
}
