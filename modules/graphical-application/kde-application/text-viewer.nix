{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.kdiff3
        pkgs.kdePackages.kompare
      ];
    };
  };

  meta = {
  };
}
