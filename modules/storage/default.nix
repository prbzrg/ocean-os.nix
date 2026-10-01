{ config, pkgs, ... }:

{
  imports = [
    # ./storage.nix
    ./clean-system.nix
  ];
}
