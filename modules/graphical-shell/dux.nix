{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf ((config.ocean-os.graphical-shell.design == "Customized") && (config.ocean-os.graphical-shell.desktop-shell == "Dux")) {
    services = {
      displayManager = lib.mkIf (config.ocean-os.graphical-shell.display-manager == "Greeter") {
        enable = true;
        dux-greeter = {
          enable = true;
        };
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
        config = lib.mkMerge [
          {
            common = {
              "org.freedesktop.impl.portal.FileChooser" = [
                "dfiles"
              ];
            };
          };
          lib.mkIf (config.ocean-os.graphical-shell.window-manager == "Niri") {
            niri = {
              "org.freedesktop.impl.portal.FileChooser" = [
                "dfiles"
              ];
            };
          };
        ];
      };
    };
  };

  meta = {
  };
}
