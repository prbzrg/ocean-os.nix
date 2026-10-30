{ config, pkgs, lib, ... }:

{
  imports = [
    ./core.nix
    ./dns.nix
    ./firewall.nix
    ./network-manager.nix
    ./bbr.nix
  ];

  options = {
    ocean-os = {
      bbr = lib.mkOption {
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
