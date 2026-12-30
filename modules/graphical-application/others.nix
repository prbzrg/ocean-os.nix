{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      obs-studio = {
        enable = true;
        enableVirtualCamera = true;
      };
    };

    environment = {
      systemPackages = [
        pkgs.jabref
      ];
    };
  };

  meta = {
  };
}
