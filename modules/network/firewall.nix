{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    networking = {
      firewall = {
        enable = true;
        backend = "nftables";
        package = pkgs.nftables;
      };
      nftables = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
