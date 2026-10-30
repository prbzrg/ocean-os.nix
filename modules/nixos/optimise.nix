{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    nix = {
      settings = {
        auto-optimise-store = true;
      };
      optimise = {
        automatic = true;
        persistent = true;
        dates = "daily";
      };
    };
  };

  meta = {
  };
}
