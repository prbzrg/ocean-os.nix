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
    ocean-os = {
      fast-dns = lib.mkOption {
        default = true;
        type = lib.types.bool;
      };
    };
  };

  config = {
  };

  meta = {
  };
}
