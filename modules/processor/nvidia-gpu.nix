{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf config.ocean-os.nvidia-gpu {
    hardware = {
      graphics = {
        enable = true;
      };
      nvidia = {
        open = true;
        nvidiaSettings = true;
        videoAcceleration = true;
        datacenter = {
          enable = false;
        };
        modesetting = {
          enable = true;
        };
        gsp = {
          enable = true;
        };
        prime = {
          offload = {
            enable = true;
            enableOffloadCmd = true;
          };
          # intelBusId = "PCI:0@0:2:0";
          # nvidiaBusId = "PCI:1@0:0:0";
        };
      };
      nvidiaOptimus = {
        disable = false;
      };
    };

    services = {
      xserver = {
        videoDrivers = [
          "nvidia"
        ];
      };
    };
  };

  meta = {
  };
}
