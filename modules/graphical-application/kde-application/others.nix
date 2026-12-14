{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    programs = {
      kde-pim = {
        enable = true;
        kmail = true;
        kontact = true;
        merkuro = true;
      };
      partition-manager = {
        enable = true;
      };
      kdeconnect = {
        enable = true;
      };
    };

    environment = {
      systemPackages = [
        pkgs.kdePackages.akonadi
        pkgs.kdePackages.akonadi-calendar
        pkgs.kdePackages.akonadi-calendar-tools
        pkgs.kdePackages.akonadi-contacts
        pkgs.kdePackages.akonadi-import-wizard
        pkgs.kdePackages.akonadi-mime
        pkgs.kdePackages.akonadi-search
        pkgs.kdePackages.akonadiconsole
        pkgs.kdePackages.akregator
        pkgs.kdePackages.kaddressbook
        pkgs.kdePackages.kalarm
        pkgs.kdePackages.kalm
        pkgs.kdePackages.kamoso
        pkgs.kdePackages.kcalc
        pkgs.kdePackages.kdepim-addons
        pkgs.kdePackages.kmix
        pkgs.kdePackages.korganizer
        pkgs.kdePackages.plasma-welcome
        pkgs.kdePackages.zanshin
        pkgs.kmymoney
        pkgs.ktimetracker
        pkgs.rsibreak
      ];
    };
  };

  meta = {
  };
}
