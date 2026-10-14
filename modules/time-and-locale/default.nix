{ config, pkgs, lib, ... }:

{
  imports = [
    ./time.nix
    ./locale.nix
  ];

  options = {
    ocean-os = {
      location = lib.mkOption {
        default = "Tehran-Iran";
        type = lib.types.enum [
          "Tehran-Iran"
          "Madrid-Spain"
          "Reykjavik-Iceland"
        ];
      };
    };
  };

  config = {
  };

  meta = {
  };
}
