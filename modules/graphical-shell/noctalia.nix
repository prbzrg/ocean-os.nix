{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf ((config.ocean-os.graphical-shell.design == "Customized") && (config.ocean-os.graphical-shell.desktop-shell == "Noctalia")) {
    services = {
      displayManager = lib.mkIf (config.ocean-os.graphical-shell.display-manager == "Greeter") {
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
  };

  meta = {
  };
}
