{ config, pkgs, ... }:

{
  # services = {
  #   umbriel = {
  #     enable = true;
  #   };
  #   displayManager = {
  #     enable = true;
  #     noctalia-greeter = {
  #       enable = true;
  #     };
  #   };
  # };

  programs = { 
    noctalia = {
      enable = true;
      recommendedServices = {
        enable = true;
      };
      systemd = {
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
