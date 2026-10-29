{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf config.ocean-os.bbr {
    boot = {
      kernelModules = [
        "tcp_bbr"
      ];
      kernel = {
        sysctl = {
          "net.core.default_qdisc" = "fq";
          "net.ipv4.tcp_congestion_control" = "bbr";
        };
      };
    };
  };

  meta = {
  };
}
