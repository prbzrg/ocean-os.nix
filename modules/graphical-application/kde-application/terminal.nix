{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.kdePackages.konsole
        pkgs.kdePackages.yakuake
      ];
    };
  };

  meta = {
  };
}
