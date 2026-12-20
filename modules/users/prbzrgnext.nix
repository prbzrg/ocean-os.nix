{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    users = {
      users = {
        prbzrgnext = {
          description = "Hossein Pourbozorg - Next Version";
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
