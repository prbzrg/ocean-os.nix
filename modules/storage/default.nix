{ config, pkgs, lib, ... }:

{
  imports = [
    ./storage-vbox.nix
    # ./storage.nix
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
