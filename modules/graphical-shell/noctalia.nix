{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkMerge [
    (lib.mkIf ((config.ocean-os.graphical-shell == "Niri-Noctalia") || (config.ocean-os.graphical-shell == "Umbriel-Noctalia")) {
      services = {
        displayManager = {
          enable = true;
          noctalia-greeter = {
            enable = true;
          };
        };
      };

      programs = { 
        noctalia = {
          enable = true;
          systemd = {
            enable = true;
          };
          recommendedServices = {
            enable = true;
          };
        };
      };

      environment = {
        systemPackages = [
          pkgs.ddcutil
        ];
      };
    })
    (lib.mkIf (config.ocean-os.graphical-shell == "Umbriel-Noctalia") {
      services = {
        umbriel = {
          enable = true;
        };
      };
    })
  ];

  meta = {
  };
}
