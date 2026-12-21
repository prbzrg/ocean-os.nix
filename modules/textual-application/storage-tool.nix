{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    services = {
      smartd = {
        enable = true;
      };
    };

    programs = {
      iotop = {
        enable = true;
        package = pkgs.iotop-c;
      };
    };

    environment = {
      systemPackages = [
        pkgs.duf
        pkgs.dust
        pkgs.hdparm
        pkgs.nvme-cli
        pkgs.parted
        pkgs.sdparm
        pkgs.smartmontools
        pkgs.usbutils
      ];
    };
  };

  meta = {
  };
}
