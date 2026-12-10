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
  };

  meta = {
  };
}
