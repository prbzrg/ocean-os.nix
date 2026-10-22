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
      sessionVariables = lib.mkIf (config.ocean-os.video-acceleration == "AMD") {
        LIBVA_DRIVER_NAME = "radeonsi";
        VDPAU_DRIVER = "va_gl";
      };
    };
  };

  meta = {
  };
}
