{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.mpv
        pkgs.smplayer
        pkgs.tuner
      ];
    };
  };

  meta = {
  };
}
