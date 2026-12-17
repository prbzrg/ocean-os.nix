{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      htop = {
        enable = true;
      };
      atop = {
        enable = true;
      };
    };

    environment = {
      systemPackages = [
        pkgs.bottom
        pkgs.btop-cuda
        pkgs.dmidecode
        pkgs.fastfetch
        pkgs.gtop
        pkgs.lm_sensors
        pkgs.lshw
        pkgs.nvitop
        pkgs.nvtop
        pkgs.pciutils
        pkgs.zenith
      ];
    };
  };

  meta = {
  };
}
