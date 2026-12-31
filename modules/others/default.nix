{ config, pkgs, lib, ... }:

{
  imports = [
    ./location.nix
    ./fonts.nix
    ./color-management.nix
    ./printing.nix
    ./github.nix
    ./manga.nix
    ./local-llm.nix
    ./google-docs.nix
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
