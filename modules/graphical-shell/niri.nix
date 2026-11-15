{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf (config.ocean-os.graphical-shell.design == "Niri") {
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
  };

  meta = {
  };
}
