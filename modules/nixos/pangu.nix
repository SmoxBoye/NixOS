{ inputs, ... }:
{
  imports = [ inputs.pangu-shell.nixosModules.default ];

  programs.hyprland.enable = true;
  programs.pangu = {
    enable = true;
    users = [ "smoxboye" ];
  };

  home-manager.users.smoxboye = {
    imports = [ inputs.pangu-shell.homeManagerModules.default ];

    programs.pangu = {
      enable = true;
      fonts.enable = false; # The NixOS module installs the fonts.
    };
  };
}
