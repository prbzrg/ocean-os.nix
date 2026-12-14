{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    environment = {
      systemPackages = [
        pkgs.coreutils-full
        pkgs.hunspell
        pkgs.hunspellDicts.all
        pkgs.hyphen
        pkgs.hyphenDicts.all
        pkgs.khal
        pkgs.remind
        pkgs.util-linux
        pkgs.wtfutil
      ];
    };
  };

  meta = {
  };
}
