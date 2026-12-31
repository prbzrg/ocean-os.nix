{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf (config.ocean-os.graphical-shell.design == "KDE-Plasma") {
    qt = {
      enable = true;
      style = "breeze";
      platformTheme = "kde";
    };

    services = {
      displayManager = {
        enable = true;
        plasma-login-manager = {
          enable = true;
        };
      };
      desktopManager = {
        plasma6 = {
          enable = true;
          enableQt5Integration = true;
        };
      };
    };

    programs = {
      xwayland = {
        enable = true;
      };
      chromium = {
        enablePlasmaBrowserIntegration = true;
        extensions = [
          "cimiefiiaegbelhefglklhhakcgmhkai" # Plasma Integration
        ];
      };
      brave = {
        extensions = [
          "cimiefiiaegbelhefglklhhakcgmhkai" # Plasma Integration
        ];
      };
    };  
  };

  meta = {
  };
}
