{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      htop = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
