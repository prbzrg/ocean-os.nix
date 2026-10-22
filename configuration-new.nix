{ config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules
  ];

  options = {
  };

  config = {
    ocean-os.location = lib.mkDefault "Tehran-Iran";
    ocean-os.graphical-shell = lib.mkDefault "KDE-Plasma";
    ocean-os.video-acceleration = lib.mkDefault "Intel";
  };

  meta = {
  };
}
