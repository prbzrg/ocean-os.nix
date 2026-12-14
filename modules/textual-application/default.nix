{ config, pkgs, lib, ... }:

{
  imports = [
    ./file-manager.nix
    ./file-utils.nix
    ./image-viewer.nix
    ./network-tool.nix
    ./others.nix
    ./processor-tool.nix
    ./shell-helpers.nix
    ./storage-tool.nix
    ./terminal-multiplexer.nix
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
