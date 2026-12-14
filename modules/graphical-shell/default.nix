{ config, pkgs, lib, ... }:

{
  imports = [
    ./wayland.nix
    ./xdg.nix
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
          default = "Dux";
          type = lib.types.enum [
            "Dux"
            "Noctalia"
            "None"
          ];
        };
        display-manager = lib.mkOption {
          default = "Greetd-Custom";
          type = lib.types.enum [
            "Greetd-Custom"
            "Greetd-Plain"
            "Greetd-Plain-Text"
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
