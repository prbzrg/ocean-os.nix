{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    services = {
      openssh = {
        enable = config.ocean-os.remote-ssh;
      };
    };
  };

  meta = {
  };
}
