{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs  = {
      bash = {
        enable = true;
        enableLsColors = true;
        vteIntegration = true;
        completion = {
          enable = true;
        };
      };
      foot = {
        enableBashIntegration = true;
      };
      atuin = {
        enableBashIntegration = true;
      };
      comma = {
        enableBashIntegration = true;
      };
      direnv = {
        enableBashIntegration = true;
      };
      zoxide = {
        enableBashIntegration = true;
      };
      starship = {
        enableBashIntegration = true;
      };
      nix-index = {
        enableBashIntegration = true;
      };
      television = {
        enableBashIntegration = true;
      };
    };

    environment = {
      shells = [
        pkgs.bash
      ];
    };
  };

  meta = {
  };
}
