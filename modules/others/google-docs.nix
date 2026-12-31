{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      chromium = {
        extensions = [
          "ghbmnnjooekpmoecnnnilnnbdlolhkhi" # Google Docs Offline
        ];
      };
      brave = {
        extensions = [
          "ghbmnnjooekpmoecnnnilnnbdlolhkhi" # Google Docs Offline
        ];
      };
    };
  };

  meta = {
  };
}
