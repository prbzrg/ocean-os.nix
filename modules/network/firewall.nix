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
      };
      nftables = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
