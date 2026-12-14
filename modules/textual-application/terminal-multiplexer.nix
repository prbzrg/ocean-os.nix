{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      screen = {
        enable = true;
      };
      tmux = {
        enable = true;
      };
    };

    environment = {
      systemPackages = [
        pkgs.byobu
      ];
    };
  };

  meta = {
  };
}
