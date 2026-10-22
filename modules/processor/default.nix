{ config, pkgs, lib, ... }:

{
  imports = [
    ./intel-video-acceleration.nix
    ./amd-video-acceleration.nix
    ./nvidia-video-acceleration.nix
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
    };
  };

  config = {
  };

  meta = {
  };
}
