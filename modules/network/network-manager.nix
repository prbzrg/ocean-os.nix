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
        ensureProfiles = {
          profiles = {
            ethernet-connection = {
              connection = {
                id = "ethernet-connection";
                type = "ethernet";
                autoconnect = true;
                autoconnect-priority = -1;
                metered = false;
              };
              ethernet = {
                auto-negotiate = true;
              };
              ipv4 = {
                ignore-auto-dns = true;
                method = "auto";
              };
              ipv6 = {
                ignore-auto-dns = true;
                method = "auto";
                addr-gen-mode = "stable-privacy";
              };
            };
          };
        };
      };
    };
  };

  meta = {
  };
}
