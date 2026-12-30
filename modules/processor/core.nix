{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    hardware = {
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
