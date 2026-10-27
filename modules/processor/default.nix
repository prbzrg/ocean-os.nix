{ config, pkgs, lib, ... }:

{
  imports = [
    ./intel-video-acceleration.nix
    ./nvidia-video-acceleration.nix
    ./nvidia-cuda.nix
  ];

  options = {
    ocean-os = {
      video-acceleration = lib.mkOption {
        default = "Intel";
        type = lib.types.enum [
          "Intel"
          "AMD"
          "Nvidia"
          "Nvidia-Open"
        ];
      };
      nvidia-cuda = lib.mkOption {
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
