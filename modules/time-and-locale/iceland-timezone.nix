{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf (config.ocean-os.location == "Reykjavik-Iceland") {
    time = {
      timeZone = "Atlantic/Reykjavik";
    };
  };

  meta = {
  };
}
