{ config, pkgs, lib, ... }:

{
  imports = [
    ./intel-gpu.nix
    ./intel-video-acceleration.nix
    ./nvidia-gpu.nix
    ./nvidia-cuda.nix
    ./nvidia-video-acceleration.nix
  ];

  options = {
    ocean-os = {
      video-acceleration = lib.mkOption {
        default = "Intel";
        type = lib.types.enum [
          "Intel"
          "Nvidia"
        ];
      };
      nvidia-cuda = lib.mkOption {
        default = false;
        type = lib.types.bool;
      };
      nvidia-gpu = lib.mkOption {
        default = false;
        type = lib.types.bool;
      };
      nvidia-nouveau = lib.mkOption {
        default = false;
        type = lib.types.bool;
      };
    };
  };

  config = {
  };

  meta = {
  };
}
