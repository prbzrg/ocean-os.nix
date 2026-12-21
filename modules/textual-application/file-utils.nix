{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.entr
        pkgs.eza
        pkgs.fd
        pkgs.file
        pkgs.findutils
        pkgs.gnutar
        pkgs.lsd
        pkgs.mcat
        pkgs.ripgrep
        pkgs.ripgrep-all
        pkgs.tree
        pkgs.which
        pkgs.xxhash
        pkgs.zstd
      ];
    };
  };

  meta = {
  };
}
