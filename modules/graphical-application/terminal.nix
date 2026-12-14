{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs  = {
      foot = {
        enable = true;
        xdg = {
          serverAutostart = true;
        };
      };
    };
  };

  meta = {
  };
}
