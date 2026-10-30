{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    nixpkgs = {
      config = {
        allowUnfree = true;
      };
    };

    nix = {
      settings = {
        experimental-features = [
          "flakes"
          "nix-command"
        ];
      };
    };

    system = {
      stateVersion = "26.05";
    };
  };

  meta = {
  };
}
