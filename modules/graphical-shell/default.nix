{ config, pkgs, ... }:

{
  imports = [
    ./wayland.nix
    # ./niri.nix
    # ./noctalia.nix
  ];
}
