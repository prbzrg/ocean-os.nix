{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    hardware = {
      graphics = {
        enable = true;
      };
    };

    services = {
      xserver = {
        videoDrivers = [
          "modesetting"
        ];
      };
    };
  };

  meta = {
  };
}
