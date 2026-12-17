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
    ocean-os.graphical-shell.design = lib.mkDefault "KDE-Plasma";
    ocean-os.nvidia-video-acceleration = lib.mkDefault false;
    ocean-os.nvidia-cuda = lib.mkDefault false;
    ocean-os.nvidia-gpu = lib.mkDefault false;
    ocean-os.nvidia-nouveau = lib.mkDefault false;
    ocean-os.power-saving = lib.mkDefault false;
    ocean-os.remote-ssh = lib.mkDefault true;
    ocean-os.fast-dns = lib.mkDefault true;
    ocean-os.fastly-cache = lib.mkDefault true;
    ocean-os.china-cache = lib.mkDefault true;
    
    services.smartd.enable = lib.mkForce false;

    specialisation = {
      niri-dux = {
        inheritParentConfig = true;
        configuration = {
          ocean-os.graphical-shell.design = "Niri";
          ocean-os.graphical-shell.desktop-shell = "Dux";
          ocean-os.graphical-shell.display-manager = "Greetd-Custom";
        };
      };
      niri-noctalia = {
        inheritParentConfig = true;
        configuration = {
          ocean-os.graphical-shell.design = "Niri";
          ocean-os.graphical-shell.desktop-shell = "Noctalia";
          ocean-os.graphical-shell.display-manager = "Ly";
        };
      };
    };
  };

  meta = {
  };
}
