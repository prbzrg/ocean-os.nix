{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf config.ocean-os.fastly-cache {
    nix = {
      settings = {
        substituters = [
          "https://aseipp-nix-cache.global.ssl.fastly.net"
          "https://aseipp-nix-cache.freetls.fastly.net"
        ];
      };
    };
  };

  meta = {
  };
}
