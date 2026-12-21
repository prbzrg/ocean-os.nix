{ config, pkgs, lib, ... }:

{
  imports = [
    ./file-utils.nix
    ./image-editor.nix
    ./media.nix
    ./network-tool.nix
    ./office.nix
    ./others.nix
    ./processor-tool.nix
    ./storage-tool.nix
    ./terminal.nix
    ./text-editor.nix
    ./text-viewer.nix
    ./web-browser.nix
  ];

  options = {
  };

  config = {
  };

  meta = {
  };
}
