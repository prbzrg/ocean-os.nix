{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.kdePackages.kinfocenter
        pkgs.kdePackages.kjournald
        pkgs.kdePackages.ksystemlog
        pkgs.kdePackages.plasma-systemmonitor
      ];
    };
  };

  meta = {
  };
}
