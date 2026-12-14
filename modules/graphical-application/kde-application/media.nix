{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.haruna
        pkgs.kdePackages.dragon
      ];
    };
  };

  meta = {
  };
}
