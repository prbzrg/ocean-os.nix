{ config, pkgs, lib, ... }:

{
  imports = [
    ./location.nix
    ./fonts.nix
    ./printing.nix
    ./manga.nix
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
