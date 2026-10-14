{ config, pkgs, ... }:

{
  imports = [
    ./storage
    ./network
    ./memory
    ./processor
    ./power
    ./time-and-locale
    ./graphical-shell
    ./graphical-application
    ./textual-shell
    ./textual-application
    ./others
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
