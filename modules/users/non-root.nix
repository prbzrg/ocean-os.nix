{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    security = {
      sudo = {
        enable = true;
        keepTerminfo = true;
        wheelNeedsPassword = true;
      };
    };
  };

  meta = {
  };
}
