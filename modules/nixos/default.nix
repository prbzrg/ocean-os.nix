{ config, pkgs, lib, ... }:

{
  imports = [
    ./core.nix
    ./optimise.nix
    ./garbage-collection.nix
    ./upgrade.nix
    ./binary-cache.nix
    ./china-cache.nix
    ./fastly-cache.nix
  ];

  options = {
    ocean-os = {
      fastly-cache = lib.mkOption {
        default = false;
        type = lib.types.bool;
      };
      china-cache = lib.mkOption {
        default = false;
        type = lib.types.bool;
      };
    };
  };

  config = {
  };

  meta = {
  };
}
