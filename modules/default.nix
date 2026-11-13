{ config, pkgs, lib, ... }:

{
  imports = [
    ./storage
    ./network
    ./memory
    ./processor
    ./power
    ./boot
    ./time-and-locale
    ./programming
    ./graphical-shell
    ./graphical-application
    ./textual-shell
    ./textual-application
    ./documentation
    ./users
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
