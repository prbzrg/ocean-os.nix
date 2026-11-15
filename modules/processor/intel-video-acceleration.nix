{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    boot = {
      kernelParams = [
        "i915.enable_guc=3"
      ];
      extraModprobeConfig = "options i915 enable_guc=3";
    };

    hardware = {
      graphics = {
        enable = true;
        extraPackages = [
          pkgs.intel-compute-runtime-legacy1
          pkgs.intel-media-driver
          pkgs.libvdpau-va-gl
          pkgs.vpl-gpu-rt
        ];
      };
    };

    environment = {
      sessionVariables = lib.mkIf (!config.ocean-os.nvidia-video-acceleration) {
        LIBVA_DRIVER_NAME = "iHD";
        VDPAU_DRIVER = "va_gl";
      };
    };
  };

  meta = {
  };
}
