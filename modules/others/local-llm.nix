{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    services = {
      ollama = {
        enable = true;
        syncModels = true;
        loadModels = [
          "gemma3:270m-it-qat"
        ];
      };
    };

    environment = {
      systemPackages = [
        pkgs.opencode
        pkgs.opencode-desktop
      ];
    };
  };

  meta = {
  };
}
