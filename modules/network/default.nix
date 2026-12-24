{ config, pkgs, lib, ... }:

{
  imports = [
    ./core.nix
    ./dns.nix
    ./firewall.nix
    ./network-manager.nix
    ./bluetooth.nix
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
