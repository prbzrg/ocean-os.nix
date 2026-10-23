{ config, pkgs, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    networking = {
      networkmanager = {
        enable = true;
        plugins = [
          pkgs.networkmanager-iodine
          pkgs.networkmanager-l2tp
          pkgs.networkmanager-libreswan
          pkgs.networkmanager-openconnect
          pkgs.networkmanager-openvpn
          pkgs.networkmanager-ssh
          pkgs.networkmanager-strongswan
        ];
      };
    };
  };

  meta = {
  };
}
