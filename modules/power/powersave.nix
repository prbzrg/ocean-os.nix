{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf config.ocean-os.power-saving {
    networking = {
      networkmanager = {
        wifi = {
          powersave = true;
        };
      };
    };

    hardware = {
      nvidia = {
        powerManagement = {
          enable = true;
          finegrained = true;
        };
      };
    };

    powerManagement = {
      enable = true;
    };

    services = {
      power-profiles-daemon = {
        enable = false;
      };
      tlp = {
        enable = true;
        pd = {
          enable = true;
        };
      };
      upower = {
        enable = true;
      };
      thermald = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
