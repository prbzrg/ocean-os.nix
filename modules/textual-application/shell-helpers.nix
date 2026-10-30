{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs  = {
      atuin = {
        enable = true;
        daemon = {
          enable = true;
        };
        settings = {
          dialect = "us";
          enter_accept = true;
          style = "auto";
          workspaces = true;
        };
      };
      foot = {
        enable = true;
        xdg = {
          serverAutostart = true;
        };
      };
      zoxide = {
        enable = true;
      };
      starship = {
        enable = true;
        interactiveOnly = true;
      };
      television = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
