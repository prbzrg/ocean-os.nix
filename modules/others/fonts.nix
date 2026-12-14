{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    fonts = {
      enableDefaultPackages = true;
      fontDir = {
        enable = true;
      };
      packages = [
        pkgs.hack-font
        pkgs.nerd-fonts.hack
        pkgs.nerd-fonts.noto
        pkgs.noto-fonts
        pkgs.noto-fonts-cjk-sans
        pkgs.noto-fonts-cjk-serif
        pkgs.noto-fonts-color-emoji
        pkgs.noto-fonts-monochrome-emoji
      ];
    };
  };

  meta = {
  };
}
