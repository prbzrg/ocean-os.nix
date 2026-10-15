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
    specialisation = {
      niri-noctalia = {
        inheritParentConfig = true;
        configuration = {
          ocean-os.graphical-shell = lib.mkForce "Niri-Noctalia";
        };
      };
    };
  };

  meta = {
  };
}
