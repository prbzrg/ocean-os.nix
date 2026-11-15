{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf (config.ocean-os.location == "Madrid-Spain") {
    time = {
      timeZone = "Europe/Madrid";
    };
  };

  meta = {
  };
}
