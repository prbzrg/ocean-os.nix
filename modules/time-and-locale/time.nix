{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    services = {
      timesyncd = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
