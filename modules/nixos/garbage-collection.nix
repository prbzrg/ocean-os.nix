{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    nix = {
      gc = {
        automatic = true;
        persistent = true;
        dates = "daily";
        options = "--delete-older-than 28d";
      };
    };

    system = {
      autoUpgrade = {
        runGarbageCollection = true;
      };
    };
  };

  meta = {
  };
}
