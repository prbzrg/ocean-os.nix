{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    hardware = {
      graphics = {
        enable = true;
      };
    };

    environment = {
      sessionVariables = lib.mkMerge [
        (lib.mkIf (config.ocean-os.nvidia-video-acceleration && !config.ocean-os.nvidia-nouveau) {
          LIBVA_DRIVER_NAME = "nvidia";
          VDPAU_DRIVER = "nvidia";
        })
        (lib.mkIf (config.ocean-os.nvidia-video-acceleration && config.ocean-os.nvidia-nouveau) {
          LIBVA_DRIVER_NAME = "nouveau";
          VDPAU_DRIVER = "va_gl";
        })
      ]; 
    };
  };

  meta = {
  };
}
