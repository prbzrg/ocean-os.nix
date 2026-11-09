{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    users = {
      manageLingering = true;
      users = {
        prbzrg = {
          linger = true;
        };
      };
    };
  };

  meta = {
  };
}
