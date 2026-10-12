{ config, pkgs, ... }:

{
  imports = [
    ./core.nix
    ./dns.nix
    ./firewall.nix
    ./network-manager.nix
  ];
}
