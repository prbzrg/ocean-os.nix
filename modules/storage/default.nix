{ config, pkgs, lib, ... }:

{
  imports = [
    ./storage-disk-1.nix
    ./storage-disk-2.nix
    ./clean-system.nix
    ./btrfs.nix
    ./usb.nix
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
