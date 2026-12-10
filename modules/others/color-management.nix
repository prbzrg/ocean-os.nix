{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    services = {
      colord = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
