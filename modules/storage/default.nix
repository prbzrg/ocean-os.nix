{ config, pkgs, ... }:

{
  imports = [
    ./storage-vbox.nix
    # ./storage.nix
    ./clean-system.nix
  ];
}
