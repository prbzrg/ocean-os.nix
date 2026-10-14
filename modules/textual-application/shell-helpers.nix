{ config, pkgs, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs  = {
      atuin = {
        enable = true;
        settings = {
          dialect = "us";
          enter_accept = true;
          style = "auto";
          workspaces = true;
        };
      };
      foot = {
        enable = true;
      };
      zoxide = {
        enable = true;
      };
      starship = {
        enable = true;
      };
      television = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
