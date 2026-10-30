{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    boot = {
      zswap = {
        enable = true;
        shrinkerEnabled = true;
        zpool = "zsmalloc";
        compressor = "zstd";
        maxPoolPercent = 25;
        acceptThresholdPercent = 90;
      };
    };
  };

  meta = {
  };
}
