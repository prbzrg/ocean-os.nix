{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    services = {
      # smartd = {
      #   enable = true;
      # };
    };

    programs = {
      iotop = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
