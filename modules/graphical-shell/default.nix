{ config, pkgs, lib, ... }:

{
  imports = [
    ./wayland.nix
    ./kde-plasma.nix
    ./niri.nix
    ./noctalia.nix
  ];

  options = {
    ocean-os = {
      graphical-shell = lib.mkOption {
        default = "KDE-Plasma";
        type = lib.types.enum [
          "KDE-Plasma"
          "Niri-Noctalia"
          "Niri-Only"
          "Umbriel-Noctalia"
        ];
      };
    };
  };

  config = {
  };

  meta = {
  };
}
