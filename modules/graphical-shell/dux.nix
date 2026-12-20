{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf ((config.ocean-os.graphical-shell.design == "Niri") && (config.ocean-os.graphical-shell.desktop-shell == "Dux")) {
    services = {
      displayManager = lib.mkIf (config.ocean-os.graphical-shell.display-manager == "Greetd-Custom") {
        enable = true;
        dux-greeter = {
          enable = true;
          configHome = config.users.users.prbzrgnext.home;
        };
      };
      power-profiles-daemon = {
        enable = true;
      };
    };

    programs = {
      dux-shell = {
        enable = true;
        systemd = {
          enable = true;
          restartIfChanged = true;
        };
      };
      dux-files = {
        enable = true;
        systemd = {
          enable = true;
          restartIfChanged = true;
        };
        portal = {
          enable = true;
        };
      };
      dux-calendar = {
        enable = true;
        systemd = {
          enable = true;
          restartIfChanged = true;
        };
      };
      dux-search = {
        enable = true;
        systemd = {
          enable = true;
        };
      };
    };

    xdg = {
      portal = {
        config = {
          common = {
            "org.freedesktop.impl.portal.FileChooser" = [
              "dfiles"
            ];
          };
          niri = {
            "org.freedesktop.impl.portal.FileChooser" = [
              "dfiles"
            ];
          };
        };
      };
    };

    environment = {
      systemPackages = [
        pkgs.adw-gtk3
        pkgs.dux-gop
      ];
    };
  };

  meta = {
  };
}
