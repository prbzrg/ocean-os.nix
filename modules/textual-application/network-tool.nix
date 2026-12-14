{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    services = {
      vnstat = {
        enable = true;
      };
    };

    programs = {
      bandwhich = {
        enable = true;
      };
      iftop = {
        enable = true;
      };
      wavemon = {
        enable = true;
      };
      trippy = {
        enable = true;
      };
      mtr = {
        enable = true;
      };
    };

    environment = {
      systemPackages = [
        pkgs.aria2
        pkgs.bind
        pkgs.curlFull
        pkgs.ethtool
        pkgs.gping
        pkgs.inetutils
        pkgs.nethogs
        pkgs.posting
        pkgs.surge-downloader
        pkgs.wget
        pkgs.wget2
      ];
    };
  };

  meta = {
  };
}
