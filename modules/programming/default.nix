{ config, pkgs, lib, ... }:

{
  imports = [
    ./nix-language.nix
    ./julia-language.nix
    ./duckdb.nix
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
