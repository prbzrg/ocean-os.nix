{ config, pkgs, lib, ... }:

{
  imports = [
    ./image-editor.nix
    ./media.nix
    ./office.nix
    ./others.nix
    ./terminal.nix
    ./text-editor.nix
    ./web-browser.nix
    ./kde-application.nix
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
