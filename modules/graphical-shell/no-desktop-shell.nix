{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf ((config.ocean-os.graphical-shell.design == "Niri") && (config.ocean-os.graphical-shell.desktop-shell == "None")) {
    security = {
      pam = {
        services = {
          swaylock = {
            enable = true;
          };
        };
      };
    };

    programs = {
      waybar = {
        enable = true;
      };
    };

    environment = {
      systemPackages = [
        pkgs.fuzzel
        pkgs.mako
        pkgs.swaybg
        pkgs.swayidle
        pkgs.swaylock
      ];
    };
  };

  meta = {
  };
}
