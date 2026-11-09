{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    users = {
      users = {
        prbzrg = {
          description = "Hossein Pourbozorg";
          enable = true;
          isNormalUser = true;
          extraGroups = [
            "audio"
            "input"
            "networkmanager"
            "render"
            "storage"
            "video"
            "wheel"
          ];
        };
      };
    };
  };

  meta = {
  };
}
