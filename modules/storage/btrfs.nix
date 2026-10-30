{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    services = {
      fstrim = {
        enable = true;
        interval = "weekly";
      };
      btrfs = {
        autoScrub = {
          enable = true;
          interval = "weekly";
        };
      };
    };
  };

  meta = {
  };
}
