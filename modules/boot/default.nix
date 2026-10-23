{ config, pkgs, ... }:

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
