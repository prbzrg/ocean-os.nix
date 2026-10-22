{ config, pkgs, ... }:

{
  imports = [
    ./core.nix
    ./optimise.nix
    ./garbage-collection.nix
    ./upgrade.nix
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
