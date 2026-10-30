{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    boot = {
      loader = {
        systemd-boot = {
          enable = true;
          editor = false;
          graceful = false;
          consoleMode = "auto";
        };
        efi = {
          canTouchEfiVariables = true;
        };
      };
    };
  };

  meta = {
  };
}
