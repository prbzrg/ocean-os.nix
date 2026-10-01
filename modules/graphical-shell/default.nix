{ config, pkgs, ... }:

{
  imports = [
    ./wayland.nix
    ./kde-plasma.nix
    # ./niri.nix
    # ./noctalia.nix
  ];
}
