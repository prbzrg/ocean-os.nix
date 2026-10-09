{ config, pkgs, ... }:

{
  imports = [
    ./storage
    ./graphical-shell
    ./graphical-application
  ];
}
