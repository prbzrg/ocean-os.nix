{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    time = lib.mkMerge [
      (lib.mkIf (ocean-os.location == "Tehran-Iran") {
        timeZone = "Asia/Tehran";
      })
      (lib.mkIf (ocean-os.location == "Madrid-Spain") {
        timeZone = "Europe/Madrid";
      })
      (lib.mkIf (ocean-os.location == "Reykjavik-Iceland") {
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
