{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.drawy
        pkgs.kdePackages.calligra
        pkgs.kdePackages.kolourpaint
        pkgs.kdePackages.okular
      ];
    };
  };

  meta = {
  };
}
