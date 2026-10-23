{ config, pkgs, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    boot = {
      kernel = {
        enable = true;
      };
      kernelPackages = pkgs.linuxPackages_latest;
    };
  };

  meta = {
  };
}
