{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      chromium = {
        enable = true;
        extensions = [
          "ghbmnnjooekpmoecnnnilnnbdlolhkhi" # Google Docs Offline
        ];
      };
    };

    environment = {
      systemPackages = [
        pkgs.chromium
        pkgs.tor-browser
      ];
    };
  };

  meta = {
  };
}
