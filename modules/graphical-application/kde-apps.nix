{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      kde-pim = {
        enable = true;
        kmail = true;
        kontact = true;
        merkuro = true;
      };
      partition-manager = {
        enable = true;
      };
      kdeconnect = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
