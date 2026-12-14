{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.kdePackages.kget
        pkgs.kdePackages.ktorrent
      ];
    };
  };

  meta = {
  };
}
