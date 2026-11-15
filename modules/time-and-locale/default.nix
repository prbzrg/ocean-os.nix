{ config, pkgs, lib, ... }:

{
  imports = [
    ./time.nix
    ./locale.nix
    ./iran-timezone.nix
    ./spain-timezone.nix
    ./iceland-timezone.nix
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
