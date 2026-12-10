{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    security = {
      rtkit = {
        enable = true;
      };
      polkit = {
        enable = true;
      };
    };

    services = {
      pipewire = {
        enable = true;
        audio = {
          enable = true;
        };
        alsa = {
          enable = true;
        };
        pulse = {
          enable = true;
        };
        wireplumber = {
          enable = true;
        };
      };
    };
  };

  meta = {
  };
}
