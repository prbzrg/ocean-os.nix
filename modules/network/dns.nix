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
        settings = {
          Resolve = {
            DNS = config.networking.nameservers;
            FallbackDNS = config.networking.nameservers;
            LLMNR = true;
            MulticastDNS = true;
            DNSSEC = true;
            DNSOverTLS = false;
            Cache = false;
            CacheFromLocalhost = false;
            DNSStubListener = true;
            ReadEtcHosts = true;
            ReadStaticRecords = true;
            ResolveUnicastSingleLabel = true;
          };
        };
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
          force_tcp = false;
          http3 = true;
          cache = true;
          ignore_system_dns = true;
          lb_strategy = "first";
          lb_estimator = true;
          bootstrap_resolvers = [
            "86.54.11.100:53"
          ];
          netprobe_address = "86.54.11.100:53";
        };
      };
    };
  };

  meta = {
  };
}
