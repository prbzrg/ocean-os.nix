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
          # "nemotron-3.5-bolt:e2b"
          "nemotron-3.5-bolt:e4b"
          # "nemotron-3.5-bolt:74b-a9b"
          # "nemotron-3.5-decision:8b"
          # "nemotron-3.5-lightning:30b-a3b"
          # "nemotron-3.5-super:120b-a12b"

          "nemotron-3-nano:4b"
          # "nemotron-3-nano:30b-a3b"
          # "nemotron-3-super:120b-a12b"
          # "nemotron3:33b"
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
