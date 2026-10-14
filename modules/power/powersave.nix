{ config, pkgs, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    networking = {
      networkmanager = {
        wifi = {
          powersave = true;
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
