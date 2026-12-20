{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs  = {
      zsh = {
        enable = true;
        enableCompletion = true;
        enableGlobalCompInit = true;
        enableLsColors = true;
        enableBashCompletion = true;
        vteIntegration = true;
        autosuggestions = {
          enable = true;
          async = true;
        };
        syntaxHighlighting = {
          enable = true;
        };
      };
      foot = {
        enableZshIntegration = true;
      };
      atuin = {
        enableZshIntegration = true;
      };
      comma = {
        enableZshIntegration = true;
      };
      direnv = {
        enableZshIntegration = true;
      };
      zoxide = {
        enableZshIntegration = true;
      };
      starship = {
        enableZshIntegration = true;
      };
      nix-index = {
        enableZshIntegration = true;
      };
      television = {
        enableZshIntegration = true;
      };
    };

    users = {
      defaultUserShell = pkgs.zsh;
      users = {
        prbzrg = {
          useDefaultShell = true;
          shell = pkgs.zsh;
        };
        prbzrgnext = {
          useDefaultShell = true;
          shell = pkgs.zsh;
        };
      };
    };

    environment = {
      shells = [
        pkgs.zsh
      ];
    };
  };

  meta = {
  };
}
