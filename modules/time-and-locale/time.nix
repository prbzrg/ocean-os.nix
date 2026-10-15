{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    time = lib.mkMerge [
      (lib.mkIf (config.ocean-os.location == "Tehran-Iran") {
        timeZone = "Asia/Tehran";
      })
      (lib.mkIf (config.ocean-os.location == "Madrid-Spain") {
        timeZone = "Europe/Madrid";
      })
      (lib.mkIf (config.ocean-os.location == "Reykjavik-Iceland") {
        timeZone = "Atlantic/Reykjavik";
      })
    ];

    services = {
      timesyncd = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
