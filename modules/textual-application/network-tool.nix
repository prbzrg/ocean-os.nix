{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    services = {
      vnstat = {
        enable = true;
      };
    };

    programs = {
      bandwhich = {
        enable = true;
      };
      iftop = {
        enable = true;
      };
      wavemon = {
        enable = true;
      };
      trippy = {
        enable = true;
      };
      mtr = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
