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
  };

  config = {
  };

  meta = {
  };
}
