{ config, pkgs, lib, ... }:

{
  imports = [
    ./core.nix
    ./optimise.nix
    ./garbage-collection.nix
    ./upgrade.nix
    ./china-cache.nix
    ./binary-cache.nix
  ];

  options = {
    ocean-os = {
      china-cache = lib.mkOption {
        default = false;
        type = lib.types.bool;
      };
      fastly-cache = lib.mkOption {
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
