{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.browsh
        pkgs.chawan
        pkgs.elinks
        pkgs.links2
        pkgs.lynx
        pkgs.w3m-full
      ];
    };
  };

  meta = {
  };
}
