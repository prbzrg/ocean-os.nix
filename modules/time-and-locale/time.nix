{ config, pkgs, ... }:

{
  time = {
    timeZone = "Asia/Tehran";
  };

  services = {
    timesyncd = {
      enable = true;
    };
  };
}
