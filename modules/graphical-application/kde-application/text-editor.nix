{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.kdePackages.kate
        pkgs.kdePackages.ghostwriter
        pkgs.kdePackages.marknote
      ];
    };
  };

  meta = {
  };
}
