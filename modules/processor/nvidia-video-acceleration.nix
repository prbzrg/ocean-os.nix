{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf (config.ocean-os.nvidia-video-acceleration && !config.ocean-os.nvidia-nouveau) {
    hardware = {
      graphics = {
        enable = true;
      };
    };

    environment = {
      sessionVariables = {
        LIBVA_DRIVER_NAME = "nvidia";
        VDPAU_DRIVER = "nvidia";
      };
    };
  };

  meta = {
  };
}
