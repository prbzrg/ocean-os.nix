{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    services = {
      printing = {
        enable = true;     
        drivers = [
          pkgs.hplipWithPlugin
        ];
        cups-pdf = {
          enable = true;
        };
      };
    };
  };

  meta = {
  };
}
