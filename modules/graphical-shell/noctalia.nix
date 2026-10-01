{ config, pkgs, ... }:

{
  # services = {
  #   displayManager = {
  #     enable = true;
  #     noctalia-greeter = {
  #       enable = true;
  #     };
  #   };
  #   umbriel = {
  #     enable = true;
  #   };
  # };

  programs = { 
    noctalia = {
      enable = true;
      systemd = {
        enable = true;
      };
      recommendedServices = {
        enable = true;
      };
    };
  };

  environment = {
    systemPackages = [
      pkgs.ddcutil
      pkgs.sound-theme-freedesktop
    ];
  };
}
