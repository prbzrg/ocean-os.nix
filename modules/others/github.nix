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
          pkgs.vscode-extensions.github.codespaces
        ];
      };
    };

    environment = {
      systemPackages = [
        pkgs.github-cli
        pkgs.github-desktop
      ];
    };
  };

  meta = {
  };
}
