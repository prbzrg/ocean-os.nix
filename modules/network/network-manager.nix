{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    networking = {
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
          macAddress = "permanent";
          scanRandMacAddress = true;
          powersave = lib.mkDefault false;
        };
      };
    };
  };

  meta = {
  };
}
