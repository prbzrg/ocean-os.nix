{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      lazygit = {
        enable = true;
      };
      git = {
        enable = true;
        package = pkgs.gitFull;
        lfs = {
          enable = true;
        };
      };
    };

    environment = {
      systemPackages = [
        pkgs.delta
        pkgs.tig
      ];
    };
  };

  meta = {
  };
}
