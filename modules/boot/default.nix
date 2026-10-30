{ config, pkgs, lib, ... }:

{
  imports = [
    ./systemd-boot.nix
    ./kernel.nix
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
