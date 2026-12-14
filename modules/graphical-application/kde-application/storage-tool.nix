{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      partition-manager = {
        enable = true;
      };
    };

    environment = {
      systemPackages = [
        pkgs.kdePackages.filelight
      ];
    };
  };

  meta = {
  };
}
