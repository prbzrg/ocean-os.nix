{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    location = {
      provider = "geoclue2";
    };

    services = {
      geoclue2 = {
        enable = true;
      };
    };
  };

  meta = {
  };
}
