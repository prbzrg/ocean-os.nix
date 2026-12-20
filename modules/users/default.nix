{ config, pkgs, lib, ... }:

{
  imports = [
    ./core.nix
    ./lingering.nix
    ./prbzrg.nix
    ./prbzrgnext.nix
    ./non-root.nix
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
