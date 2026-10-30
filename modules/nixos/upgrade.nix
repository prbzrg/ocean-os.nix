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
        operation = "switch";
        dates = "daily";
        flake = "/root/ocean-os.nix#ocean-os";
      };
    };
  };

  meta = {
  };
}
