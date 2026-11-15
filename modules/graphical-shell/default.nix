{ config, pkgs, lib, ... }:

{
  imports = [
    ./wayland.nix
    ./kde-plasma.nix
    ./niri.nix
    ./ly.nix
    ./noctalia.nix
    ./dux.nix
    ./no-desktop-shell.nix
  ];

  options = {
    ocean-os = {
      graphical-shell = {
        design = lib.mkOption {
          default = "KDE-Plasma";
          type = lib.types.enum [
            "KDE-Plasma"
            "Niri"
            "None"
          ];
        };
        desktop-shell = lib.mkOption {
          default = "Noctalia";
          type = lib.types.enum [
            "Noctalia"
            "Dux"
            "None"
          ];
        };
        display-manager = lib.mkOption {
          default = "Greeter";
          type = lib.types.enum [
            "Greeter"
            "Ly"
          ];
        };
      };
    };
  };

  config = {
  };

  meta = {
  };
}
