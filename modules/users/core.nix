{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      enableAllTerminfo = true;
      homeBinInPath = true;
      localBinInPath = true;
    };
  };

  meta = {
  };
}
