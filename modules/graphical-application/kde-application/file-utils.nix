{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.kdePackages.ark
        pkgs.kdePackages.kfind
        pkgs.kdePackages.sweeper
      ];
    };
  };

  meta = {
  };
}
