{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    console = {
      keyMap = "us";
    };
    
    i18n = {
      defaultCharset = "UTF-8";
      defaultLocale = "en_US.UTF-8";
      extraLocales = "all";
    };
  };

  meta = {
  };
}
