{ config, pkgs, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      sessionVariables = {
        NIXOS_OZONE_WL = "1";
      };
    };
  };

  meta = {
  };
}
