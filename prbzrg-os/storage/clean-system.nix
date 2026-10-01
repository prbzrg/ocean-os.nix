{ config, pkgs, ... }:

{
  boot = {
    tmp = {
      cleanOnBoot = true;
      useTmpfs = true;
      tmpfsHugeMemoryPages = "always";
    };
  };
}
