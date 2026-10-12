{ config, pkgs, ... }:

{
  networking = {
    hostName = "ocean-os";
    domain = "home.arpa";
  };
}
