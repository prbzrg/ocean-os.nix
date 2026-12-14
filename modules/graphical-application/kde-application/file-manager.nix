{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.kdePackages.dolphin
        pkgs.kdePackages.dolphin-plugins
      ];
    };
  };

  meta = {
  };
}
