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
          pkgs.vscode-extensions.github.copilot-chat
        ];
      };
    };

    environment = {
      systemPackages = [
        pkgs.kdePackages.kate
      ];
    };
  };

  meta = {
  };
}
