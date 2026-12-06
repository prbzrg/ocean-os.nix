{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf ((config.ocean-os.graphical-shell.design == "Niri") &&
      ((config.ocean-os.graphical-shell.display-manager == "Greetd-Plain") ||
          (config.ocean-os.graphical-shell.display-manager == "Greetd-Plain-Text"))) {
    services = {
      greetd = {
        enable = true;
        useTextGreeter = (config.ocean-os.graphical-shell.display-manager == "Greetd-Plain-Text");
        settings = {
          default_session = {
            command = "${config.programs.niri.package}/bin/niri-session";
          };
        };
      };
    };
  };

  meta = {
  };
}
