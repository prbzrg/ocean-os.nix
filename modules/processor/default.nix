{ config, pkgs, lib, ... }:

{
  imports = [
    ./core.nix
    ./intel-cpu.nix
    ./intel-gpu.nix
    ./intel-video-acceleration.nix
    ./nvidia-gpu.nix
    ./nvidia-cuda.nix
    ./nvidia-video-acceleration.nix
    ./nvidia-video-acceleration-nouveau.nix
  ];

  options = {
    ocean-os = {
      nvidia-video-acceleration = lib.mkOption {
        default = config.ocean-os.nvidia-gpu;
        type = lib.types.bool;
      };
      nvidia-cuda = lib.mkOption {
        default = config.ocean-os.nvidia-gpu;
        type = lib.types.bool;
      };
      nvidia-gpu = lib.mkOption {
        default = true;
        type = lib.types.bool;
      };
      nvidia-nouveau = lib.mkOption {
        default = !config.ocean-os.nvidia-gpu;
        type = lib.types.bool;
      };
    };
  };

  config = {
  };

  meta = {
  };
}
