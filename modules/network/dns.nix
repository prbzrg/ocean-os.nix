{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    networking = {
      nameservers = [
        "::1"
        "127.0.0.1"
      ];
    };

    services = {
      resolved = {
        enable = true;
      };
      dnscrypt-proxy = {
        enable = true;
        upstreamDefaults = true;
        settings = {
          listen_addresses = [
            "[::1]:53"
            "127.0.0.1:53"
          ];
          ipv4_servers = true;
          ipv6_servers = true;
          dnscrypt_servers = config.ocean-os.fast-dns;
          doh_servers = true;
          odoh_servers = false;
          require_dnssec = true;
          require_nolog = true;
          require_nofilter = true;
          force_tcp = !config.ocean-os.fast-dns;
          http3 = true;
          cache = config.ocean-os.fast-dns;
          ignore_system_dns = true;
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
