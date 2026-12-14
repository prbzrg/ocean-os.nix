{ config, pkgs, lib, ... }:

{
  imports = [
    ./file-manager.nix
    ./file-utils.nix
    ./image-editor.nix
    ./image-viewer.nix
    ./media.nix
    ./network-tool.nix
    ./office.nix
    ./others.nix
    ./processor-tool.nix
    ./storage-tool.nix
    ./terminal.nix
    ./text-editor.nix
    ./text-viewer.nix
    ./version-control.nix
    ./web-browser.nix
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
