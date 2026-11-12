{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf (!config.ocean-os.power-saving) {
    networking = {
      networkmanager = {
        wifi = {
          powersave = false;
        };
      };
    };
  };

  meta = {
  };
}
