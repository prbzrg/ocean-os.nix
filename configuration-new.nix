{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules
  ];

  options = {
  };

  config = {
    ocean-os.location = "Tehran-Iran";
    ocean-os.graphical-shell = "KDE-Plasma";
  };

  meta = {
  };
}
