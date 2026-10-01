{ config, pkgs, ... }:

{
  imports = [
    ./storage
    ./graphical-shell
  ];
}
