{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkMerge [
    (lib.mkIf ((config.ocean-os.graphical-shell == "Niri-Noctalia") || (config.ocean-os.graphical-shell == "Niri-Only")) {
      security = {
        polkit = {
          enable = true;
        };
      };

      programs = {
        niri = {
          enable = true;
          useNautilus = true;
        };
      };

      environment = {
        systemPackages = [
          pkgs.alacritty
          pkgs.xwayland-satellite
        ];
      };
    })
    (lib.mkIf (config.ocean-os.graphical-shell == "Niri-Only") {
      security = {
        pam = {
          services = {
            swaylock = {
              enable = true;
            };
          };
        };
      };

      services = {
        greetd = {
          enable = true;
          settings = {
            default_session = {
              command = "${config.programs.niri.package}/bin/niri-session";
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
    })
  ];

  meta = {
  };
}
