{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    networking = {
      wireless = {
        iwd = {
          enable = true;
        };
      };
      modemmanager = {
        enable = true;
      };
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
        ethernet = {
          macAddress = "permanent";
        };
        wifi = {
          backend = "iwd";
          macAddress = "permanent";
          scanRandMacAddress = true;
        };
      };
    };
  };

  meta = {
  };
}
