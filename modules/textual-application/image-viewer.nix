{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.imv
        pkgs.timg
      ];
    };
  };

  meta = {
  };
}
