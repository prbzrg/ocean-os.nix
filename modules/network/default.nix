{ config, pkgs, lib, ... }:

{
  imports = [
    ./core.nix
    ./dns.nix
    ./firewall.nix
    ./network-manager.nix
    ./bluetooth.nix
    ./ssh.nix
  ];

  options = {
    ocean-os = {
      fast-dns = lib.mkOption {
        default = false;
        type = lib.types.bool;
      };
      remote-ssh = lib.mkOption {
        default = false;
        type = lib.types.bool;
      };
    };
  };

  config = {
  };

  meta = {
  };
}
