{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.libreoffice-qt
      ];
    };
  };

  meta = {
  };
}
