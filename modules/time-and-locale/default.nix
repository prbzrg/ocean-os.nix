{ config, pkgs, ... }:

{
  imports = [
    ./time.nix
    ./locale.nix
  ];
}
