{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    documentation = {
      enable = true;
      doc = {
        enable = true;
      };
      dev = {
        enable = true;
      };
      man = {
        enable = true;
        cache = {
          enable = true;
        };
      };
      info = {
        enable = true;
      };
      nixos = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
