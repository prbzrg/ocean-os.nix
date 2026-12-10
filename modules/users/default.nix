{ config, pkgs, lib, ... }:

{
  imports = [
    ./core.nix
    ./lingering.nix
    ./prbzrg.nix
    ./non-root.nix
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
