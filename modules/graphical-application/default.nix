{ config, pkgs, lib, ... }:

{
  imports = [
    ./file-manager.nix
    ./image-editor.nix
    ./image-viewer.nix
    ./media.nix
    ./office.nix
    ./others.nix
    ./terminal.nix
    ./text-editor.nix
    ./text-viewer.nix
    ./version-control.nix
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
