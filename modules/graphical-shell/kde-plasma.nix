{ config, pkgs, ... }:

{
  qt = {
    enable = true;
    style = "breeze";
    platformTheme = "kde";
  };

  services = {
    displayManager = {
      enable = true;
      plasma-login-manager = {
        enable = true;
      };
    };
    desktopManager = {
      plasma6 = {
        enable = true;
        enableQt5Integration = true;
      };
    };
  };

  programs = {
    chromium ={
      enablePlasmaBrowserIntegration = true;
    };
  };  
}
