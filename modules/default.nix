{ config, pkgs, ... }:

{
  imports = [
    ./storage
    ./network
    ./power
    ./time-and-locale
    ./graphical-shell
    ./graphical-application
    ./textual-shell
    ./textual-application
  ];
}
