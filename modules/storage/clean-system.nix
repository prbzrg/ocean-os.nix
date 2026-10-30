{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    boot = {
      tmp = {
        cleanOnBoot = true;
        useTmpfs = true;
        tmpfsHugeMemoryPages = "always";
      };
    };
  };

  meta = {
  };
}
