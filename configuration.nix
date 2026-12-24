{ config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules
  ];

  options = {
  };

  config = {
    # ocean-os.location = lib.mkDefault "Tehran-Iran";
    # ocean-os.graphical-shell.design = lib.mkDefault "KDE-Plasma";
    # ocean-os.nvidia-video-acceleration = lib.mkDefault true;
    # ocean-os.nvidia-cuda = lib.mkDefault true;
    # ocean-os.nvidia-gpu = lib.mkDefault true;
    # ocean-os.nvidia-nouveau = lib.mkDefault false;
    # ocean-os.power-saving = lib.mkDefault false;
    # ocean-os.remote-ssh = lib.mkDefault false;
    # ocean-os.fast-dns = lib.mkDefault false;
    # ocean-os.fastly-cache = lib.mkDefault false;
    # ocean-os.china-cache = lib.mkDefault false;

    specialisation = {
      niri-dux = {
        inheritParentConfig = true;
        configuration = {
          ocean-os.graphical-shell.design = "Niri";
          # ocean-os.graphical-shell.desktop-shell = "Dux";
          # ocean-os.graphical-shell.display-manager = "Greetd-Custom";
        };
      };
    };
  };

  meta = {
  };
}
