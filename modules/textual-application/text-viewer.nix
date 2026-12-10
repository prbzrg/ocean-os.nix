{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      less = {
        enable = true;
      };
      bat = {
        enable = true;
        extraPackages = [
          pkgs.bat-extras.batdiff
          pkgs.bat-extras.batgrep
          pkgs.bat-extras.batman
          pkgs.bat-extras.batpipe
          pkgs.bat-extras.batwatch
          pkgs.bat-extras.prettybat
        ];
      };
    };
  };

  meta = {
  };
}
