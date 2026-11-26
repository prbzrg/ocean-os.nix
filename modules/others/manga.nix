{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.manga-cli
        pkgs.manga-tui
        pkgs.mangal
        pkgs.mangareader
        pkgs.mangayomi
      ];
    };
  };

  meta = {
  };
}
