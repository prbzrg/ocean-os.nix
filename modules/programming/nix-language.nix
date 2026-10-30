{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      vscode = {
        extensions = [
          pkgs.vscode-extensions.jnoortheen.nix-ide
        ];
      };
    };
    
    environment = {
      systemPackages = [
        pkgs.nixfmt
        pkgs.nil
        pkgs.nixd
      ];
    };
  };

  meta = {
  };
}
