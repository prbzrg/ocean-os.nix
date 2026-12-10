{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    hardware = {
      enableAllFirmware = true;
      enableAllHardware = true;
      enableRedistributableFirmware = true;
    };

    services = {
      fwupd = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
