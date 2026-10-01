{ config, pkgs, ... }:

{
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
}
