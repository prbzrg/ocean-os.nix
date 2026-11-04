{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf !config.ocean-os.power-saving {
    networking = {
      networkmanager = {
        wifi = {
          powersave = false;
        };
      };
    };

    hardware = {
      nvidia = {
        powerManagement = {
          enable = false;
          finegrained = false;
        };
      };
    };

    powerManagement = {
      enable = false;
    };
  };

  meta = {
  };
}
