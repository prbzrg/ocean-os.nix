{ config, pkgs, ... }:

{
  imports = [
    ./storage
    ./network
    ./memory
    ./processor
    ./power
    ./time-and-locale
    ./programming
    ./graphical-shell
    ./graphical-application
    ./textual-shell
    ./textual-application
    ./nixos
    ./others
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
