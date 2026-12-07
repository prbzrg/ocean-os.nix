{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    hardware = {
      usbStorage = {
        manageShutdown = true;
      };
    };
  };

  meta = {
  };
}
