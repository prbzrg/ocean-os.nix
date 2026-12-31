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
      };
      brave = {
        enable = true;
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
