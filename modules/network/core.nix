{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    networking = {
      hostName = "ocean-os";
      domain = "home.arpa";
    };
  };

  meta = {
  };
}
