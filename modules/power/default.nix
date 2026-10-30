{ config, pkgs, lib, ... }:

{
  imports = [
    ./powersave.nix
  ];

  options = {
    ocean-os = {
      power-saving = lib.mkOption {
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
