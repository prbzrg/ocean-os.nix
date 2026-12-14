{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      vscode = {
        enable = true;
        defaultEditor = true;
        package = pkgs.vscodium;
        extensions = [
        ];
      };
    };
  };

  meta = {
  };
}
