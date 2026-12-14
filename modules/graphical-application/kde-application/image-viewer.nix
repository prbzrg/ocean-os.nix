{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.kdePackages.gwenview
      ];
    };
  };

  meta = {
  };
}
