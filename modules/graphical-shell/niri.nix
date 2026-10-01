{ config, pkgs, ... }:

{
  security = {
    polkit = {
      enable = true;
    };
    # pam = {
    #   services = {
    #     swaylock = {
    #       enable = true;
    #     };
    #   };
    # };
  };

  # services = {
  #   greetd = {
  #     enable = true;
  #     settings = {
  #       default_session = {
  #         command = "${config.programs.niri.package}/bin/niri-session";
  #       };
  #     };
  #   };
  # };

  programs = {
    niri = {
      enable = true;
      useNautilus = true;
    };
    # waybar = {
    #   enable = true;
    # };
  };

  environment = {
    systemPackages = [
      pkgs.alacritty
      # pkgs.fuzzel
      # pkgs.mako
      # pkgs.swaybg
      # pkgs.swayidle
      # pkgs.swaylock
      pkgs.xwayland-satellite
    ];
  };
}
