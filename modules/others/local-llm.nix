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
          "nemotron-3.5-bolt:e4b" # e4b
          # "nemotron-3.5-bolt:latest" # 74b
          # "nemotron-3.5-lightning:latest" # 30b
          # "nemotron-3.5-super:latest" # 120b

          "nemotron-3-nano:4b" # 4b
          # "nemotron-3-nano:latest" # 30b
          # "nemotron3:latest" # 33b
          # "nemotron-3-super:latest" # 120b
        ];
        environmentVariables = {
          OLLAMA_CONTEXT_LENGTH = "${toString (256 * 1024)}";
        };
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
