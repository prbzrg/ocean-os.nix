{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      yazi = {
        enable = true;
      };
    };

    environment = {
      systemPackages = [
        pkgs.mc
      ];
    };
  };

  meta = {
  };
}
