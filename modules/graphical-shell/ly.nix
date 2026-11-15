{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf ((config.ocean-os.graphical-shell.design == "Niri") && (config.ocean-os.graphical-shell.display-manager == "Ly")) {
    services = {
      displayManager = {
        enable = true;
        ly = {
          enable = true;
        };
      };
    };
  };

  meta = {
  };
}
