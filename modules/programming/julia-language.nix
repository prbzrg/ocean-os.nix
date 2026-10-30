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
          pkgs.vscode-extensions.julialang.language-julia
        ];
      };
    };
    
    environment = {
      systemPackages = [
        pkgs.julia
      ];
    };
  };

  meta = {
  };
}
