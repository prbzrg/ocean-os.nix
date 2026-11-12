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
    ocean-os.nvidia-video-acceleration = lib.mkDefault false;
    ocean-os.nvidia-cuda = lib.mkDefault false;
    ocean-os.nvidia-gpu = lib.mkDefault false;
    ocean-os.nvidia-nouveau = lib.mkDefault false;
    ocean-os.power-saving = lib.mkDefault false;
    ocean-os.fast-dns = lib.mkDefault false;
    ocean-os.china-cache = lib.mkDefault false;
    ocean-os.fastly-cache = lib.mkDefault false;
  };

  meta = {
  };
}
