{ config, pkgs, ... }:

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
          memtest86 = {
            enable = true;
          };
          netbootxyz = {
            enable = true;
          };
          edk2-uefi-shell = {
            enable = false;
          };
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
