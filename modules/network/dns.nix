{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    networking = {
      networkmanager = {
        dns = "none";
      };
      resolvconf = {
        enable = true;
        useLocalResolver = true;
        dnsExtensionMechanism = true;
      };
    };

    services = {
      dnscrypt-proxy = {
        enable = true;
        upstreamDefaults = true;
        settings = {
          listen_addresses = [
            "127.0.0.1:53"
            "[::1]:53"
          ];
          ipv4_servers = true;
          ipv6_servers = true;
          dnscrypt_servers = false;
          doh_servers = true;
          odoh_servers = false;
          require_dnssec = true;
          require_nolog = true;
          require_nofilter = true;
          force_tcp = true;
          http3 = true;
          cache = true;
          lb_strategy = "first";
          lb_estimator = true;
          bootstrap_resolvers = [
            "9.9.9.9:53"
          ];
          netprobe_address = "9.9.9.9:53";
        };
      };
    };
  };

  meta = {
  };
}
