{ config, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];

  boot = {
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
    tmp.cleanOnBoot = true;
    tmp.useTmpfs = true;
    zswap.enable = true;
    zswap.compressor = "zstd";
    plymouth.enable = true;
    kernelParams = [ "i915.enable_guc=3" ];
  };

  fileSystems = {
    "/".options = [ "defaults" "compress=zstd:-1" ];
    "/nix".options = [ "defaults" "compress=zstd:-1" "noatime" ];
    "/home".options = [ "defaults" "compress=zstd:-1" ];
    "/swap".options = [ "defaults" "noatime" ];
  };

  swapDevices = [ {
   device = "/swap/swapfile";
   size = 8*1024;
  } ];

  networking = {
    networkmanager.enable = true;
    networkmanager.dns = "none";
    nameservers = [ "::1" ];
    firewall.enable = true;
    nftables.enable = true;
  };

  time = {
    timeZone = "Asia/Tehran";
  };

  console = {
    enable = true;
    keyMap = "us";
  };

  i18n = {
    defaultCharset = "UTF-8";
    defaultLocale = "en_US.UTF-8";
    extraLocales = [
      "es_ES.UTF-8/UTF-8"
      "fa_IR/UTF-8"
    ];
  };

  fonts = {
    enableDefaultPackages = true;
    fontDir.enable = true;
    fontconfig.defaultFonts = {
      emoji = [ "Noto Emoji" ];
      monospace = [ "Noto Sans Mono" ];
      sansSerif = [ "Noto Sans" ];
      serif = [ "Noto Serif" ];
    };
    packages = [
      pkgs.noto-fonts
      pkgs.noto-fonts-cjk-sans
      pkgs.noto-fonts-cjk-serif
      pkgs.noto-fonts-color-emoji
      pkgs.noto-fonts-monochrome-emoji
    ];
  };

  security = {
    polkit.enable = true;
    rtkit.enable = true;
  };

  powerManagement = {
    enable = true;
    powertop.enable = true;
  };

  hardware = {
    enableAllFirmware = true;
    enableRedistributableFirmware = true;
    cpu.intel.updateMicrocode = true;
    cpu.intel.sgx.provision.enable = true;
    bluetooth.enable = true;
    graphics.enable = true;
    graphics.extraPackages = [
      pkgs.intel-compute-runtime-legacy1
      pkgs.intel-media-driver
      pkgs.libvdpau-va-gl
      pkgs.vpl-gpu-rt
    ];
  };

  services = {
    colord.enable = true;
    desktopManager.plasma6.enable = true;
    displayManager.plasma-login-manager.enable = true;
    firewalld.enable = true;
    fwupd.enable = true;
    hdapsd.enable = true;
    openssh.enable = true;
    power-profiles-daemon.enable = false;
    printing.enable = true;
    thermald.enable = true;
    timesyncd.enable = true;
    tlp.enable = true;
    tlp.pd.enable = true;
    btrfs = {
      autoScrub.enable = true;
      autoScrub.interval = "weekly";
    };
    fstrim = {
      enable = true;
      interval = "weekly";
    };
    ollama = {
      enable = true;
      syncModels = true;
      loadModels = [ "gemma3:270m-it-qat" ];
    };
    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
      jack.enable = true;
    };
    dnscrypt-proxy = {
      enable = true;
      settings = {
        listen_addresses = [ "[::1]:53" ];
        ipv4_servers = true;
        ipv6_servers = true;
        dnscrypt_servers = true;
        doh_servers = true;
        odoh_servers = false;
        require_dnssec = true;
        require_nolog = true;
        require_nofilter = true;
        force_tcp = false;
        http3 = true;
        cache = true;
        lb_strategy = "first";
        lb_estimator = true;
        bootstrap_resolvers = [ "9.9.9.9:53" ];
        netprobe_address  = "9.9.9.9:53";
      };
    };
  };

  programs = {
    atuin.enable = true;
    atuin.settings = {
      dialect = "us";
      style = "auto";
      workspaces = true;
    };
    bandwhich.enable = true;
    bash.enable = false;
    chromium.enable = true;
    chromium.enablePlasmaBrowserIntegration = true;
    git.enable = true;
    git.lfs.enable = true;
    htop.enable = true;
    iftop.enable = true;
    iotop.enable = true;
    lazygit.enable = true;
    less.enable = true;
    nano.enable = true;
    nano.syntaxHighlight = true;
    obs-studio.enable = true;
    obs-studio.enableVirtualCamera = true;
    partition-manager.enable = true;
    screen.enable = true;
    starship.enable = true;
    tmux.enable = true;
    zoxide.enable = true;
    bat ={
      enable = true;
      extraPackages = [
        pkgs.bat-extras.batdiff
        pkgs.bat-extras.batgrep
        pkgs.bat-extras.batman
        pkgs.bat-extras.batpipe
        pkgs.bat-extras.batwatch
        pkgs.bat-extras.prettybat
      ];
    };
    kde-pim = {
      enable = true;
      kmail = true;
      kontact = true;
      merkuro = true;
    };
    zsh = {
      enable = true;
      enableCompletion = true;
      enableGlobalCompInit = true;
      enableLsColors = true;
      autosuggestions.enable = true;
      autosuggestions.async = true;
      syntaxHighlighting.enable = true;
    };
    vscode = {
      enable = true;
      defaultEditor = true;
      package = pkgs.vscodium;
      extensions = [
        pkgs.vscode-extensions.github.copilot-chat
        pkgs.vscode-extensions.jnoortheen.nix-ide
        pkgs.vscode-extensions.julialang.language-julia
      ];
    };
  };

  users = {
    defaultUserShell = pkgs.zsh;
    users."prbzrg" = {
      description = "Hossein Pourbozorg";
      isNormalUser = true;
      shell = pkgs.zsh;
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

  environment = {
    sessionVariables = {
      LIBVA_DRIVER_NAME = "iHD";
      NIXOS_OZONE_WL = "1";
      VDPAU_DRIVER = "va_gl";
    };
    shells = [
      pkgs.zsh
    ];
    systemPackages = [
      pkgs.acpi
      pkgs.brave
      pkgs.btop
      pkgs.byobu
      pkgs.coreutils-full
      pkgs.curlFull
      pkgs.delta
      pkgs.difftastic
      pkgs.diffutils
      pkgs.dmidecode
      pkgs.duf
      pkgs.dust
      pkgs.entr
      pkgs.eza
      pkgs.fastfetch
      pkgs.fd
      pkgs.file
      pkgs.findutils
      pkgs.gimp
      pkgs.github-cli
      pkgs.github-copilot-cli
      pkgs.github-desktop
      pkgs.gping
      pkgs.haruna
      pkgs.hdparm
      pkgs.hunspell
      pkgs.hunspellDicts.en_US
      pkgs.hunspellDicts.es_ES
      pkgs.hunspellDicts.fa_IR
      pkgs.hyphenDicts.en_US
      pkgs.hyphenDicts.es_ES
      pkgs.jabref
      pkgs.julia
      pkgs.kdePackages.calligra
      pkgs.kdePackages.dolphin
      pkgs.kdePackages.dragon
      pkgs.kdePackages.falkon
      pkgs.kdePackages.kaddressbook
      pkgs.kdePackages.kalarm
      pkgs.kdePackages.kate
      pkgs.kdePackages.kcalc
      pkgs.kdePackages.kdenlive
      pkgs.kdePackages.kget
      pkgs.kdePackages.kjournald
      pkgs.kdePackages.kmail
      pkgs.kdePackages.kompare
      pkgs.kdePackages.konqueror
      pkgs.kdePackages.konsole
      pkgs.kdePackages.kontact
      pkgs.kdePackages.korganizer
      pkgs.kdePackages.ksystemlog
      pkgs.kdePackages.ktorrent
      pkgs.kdePackages.merkuro
      pkgs.kdiff3
      pkgs.krita
      pkgs.ktimetracker
      pkgs.libreoffice-qt
      pkgs.lm_sensors
      pkgs.lsd
      pkgs.lshw
      pkgs.mc
      pkgs.mcat
      pkgs.mdfried
      pkgs.micro-full
      pkgs.mpv
      pkgs.nethogs
      pkgs.nil
      pkgs.nvme-cli
      pkgs.pandoc
      pkgs.pciutils
      pkgs.ripgrep
      pkgs.ripgrep-all
      pkgs.sdparm
      pkgs.smartmontools
      pkgs.smplayer
      pkgs.tig
      pkgs.timg
      pkgs.tor-browser
      pkgs.tree
      pkgs.usbutils
      pkgs.util-linux
      pkgs.wget
      pkgs.which
      pkgs.zenith
      pkgs.zstd
    ];
  };

  nixpkgs = {
    config.allowUnfree = true;
  };

  nix = {
    settings.auto-optimise-store = true;
    settings.experimental-features = [ "nix-command" "flakes" ];
    optimise = {
      automatic = true;
      dates = "daily";
    };
    gc = {
      automatic = true;
      dates = "daily";
      options = "--delete-older-than 28d";
    };
  };

  system = {
    stateVersion = "26.05";
    autoUpgrade = {
      enable = true;
      dates = "daily";
      runGarbageCollection = true;
      flake = "/etc/nixos/flake.nix";
    };
  };
}
