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
          pkgs.vscode-extensions.github.copilot
        ];
      };
    };

    environment = {
      systemPackages = [
        pkgs.github-cli
        pkgs.github-copilot-app
        pkgs.github-copilot-cli
        pkgs.github-desktop
      ];
    };
  };

  meta = {
  };
}
