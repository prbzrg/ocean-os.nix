{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.kdePackages.falkon
        pkgs.kdePackages.konqueror
      ];
    };
  };

  meta = {
  };
}
