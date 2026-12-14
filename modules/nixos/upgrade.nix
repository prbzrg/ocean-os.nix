{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    system = {
      autoUpgrade = {
        enable = true;
        persistent = true;
        upgrade = true;
        runGarbageCollection = true;
        operation = "boot";
        dates = "weekly";
        flake = "/root/ocean-os.nix#ocean-os";
        allowReboot = false;
        rebootWindow = {
          lower = "23:30";
          upper = "05:30";
        };
      };
    };
  };

  meta = {
  };
}
