{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    xdg = {
      mime = {
        enable = true;
      };
      menus = {
        enable = true;
      };
      icons = {
        enable = true;
      };
      portal = {
        enable = true;
        xdgOpenUsePortal = true;
      };
      sounds = {
        enable = true;
      };
      autostart = {
        enable = true;
        install = true;
      };
      directories = {
        enable = true;
      };
      terminal-exec = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
