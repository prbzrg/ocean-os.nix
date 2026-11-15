{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf ((config.ocean-os.graphical-shell.design == "Customized") && (config.ocean-os.graphical-shell.window-manager == "Niri")) (lib.mkMerge [
    {
      security = {
        polkit = {
          enable = true;
        };
      };

      services = {
        displayManager = {
          dux-greeter = {
            compositor = {
              name = "niri";
            };
          };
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
    }
    lib.mkIf (config.ocean-os.graphical-shell.desktop-shell == "None") {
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
        greetd = lib.mkIf (config.ocean-os.graphical-shell.display-manager == "Greeter") {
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
    }
  ]);

  meta = {
  };
}
