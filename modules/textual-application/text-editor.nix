{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      nano = {
        enable = true;
        syntaxHighlight = true;
      };
    };

    environment = {
      systemPackages = [
        pkgs.micro-full
        pkgs.pandoc
      ];
    };
  };

  meta = {
  };
}
