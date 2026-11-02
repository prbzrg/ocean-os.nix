{ config, pkgs, lib, ... }:

{
  imports = [
    ./core.nix
    ./dns.nix
    ./firewall.nix
    ./network-manager.nix
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
