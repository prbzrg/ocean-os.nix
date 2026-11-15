{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf (config.ocean-os.location == "Tehran-Iran") {
    time = {
      timeZone = "Asia/Tehran";
    };
  };

  meta = {
  };
}
