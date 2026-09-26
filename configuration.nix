{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  boot = {
    loader = {
      systemd-boot = {
        enable = true;
      };
      efi = {
        canTouchEfiVariables = true;
      };
    };
    tmp = {
      cleanOnBoot = true;
      useTmpfs = true;
    };
    zswap = {
      enable = true;
      compressor = "zstd";
    };
    plymouth = {
      enable = true;
    };
    kernelParams = [
      "i915.enable_guc=3"
    ];
  };

  fileSystems = {
    "/" = {
      options = [
        "defaults"
        "compress=zstd:-1"
      ];
    };
    "/nix" = {
      options = [
        "defaults"
        "compress=zstd:-1"
        "noatime"
      ];
    };
    "/home" = {
      options = [
        "defaults"
        "compress=zstd:-1"
      ];
    };
    "/swap" = {
      options = [
        "defaults"
        "noatime"
      ];
    };
  };

  swapDevices = [
    {
      device = "/swap/swapfile";
      size = 8 * 1024;
    }
  ];

  networking = {
    networkmanager = {
      enable = true;
      dns = "none";
    };
    nameservers = [
      "127.0.0.1"
      "::1"
    ];
    firewall = {
      enable = true;
    };
    nftables = {
      enable = true;
    };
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
    fontDir = {
      enable = true;
    };
    fontconfig = {
      defaultFonts = {
        emoji = [
          "Noto Emoji"
        ];
        monospace = [
          "Hack"
          "Noto Sans Mono"
        ];
        sansSerif = [
          "Noto Sans"
        ];
        serif = [
          "Noto Serif"
        ];
      };
    };
    packages = [
      pkgs.hack-font
      pkgs.noto-fonts
      pkgs.noto-fonts-cjk-sans
      pkgs.noto-fonts-cjk-serif
      pkgs.noto-fonts-color-emoji
      pkgs.noto-fonts-monochrome-emoji
    ];
  };

  security = {
    polkit = {
      enable = true;
    };
    rtkit = {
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

  powerManagement = {
    enable = true;
  };

  hardware = {
    enableAllFirmware = true;
    enableRedistributableFirmware = true;
    cpu = {
      intel = {
        updateMicrocode = true;
        sgx = {
          provision = {
            enable = true;
          };
        };
      };
    };
    graphics = {
      enable = true;
      extraPackages = [
        pkgs.intel-compute-runtime-legacy1
        pkgs.intel-media-driver
        pkgs.libvdpau-va-gl
        pkgs.vpl-gpu-rt
      ];
    };
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
  };

  services = {
    power-profiles-daemon = {
      enable = false;
    };
    colord = {
      enable = true;
    };
    fwupd = {
      enable = true;
    };
    openssh = {
      enable = true;
    };
    printing = {
      enable = true;
    };
    thermald = {
      enable = true;
    };
    timesyncd = {
      enable = true;
    };
    upower = {
      enable = true;
    };
    # umbriel = {
    #   enable = true;
    # };
    fstrim = {
      enable = true;
      interval = "weekly";
    };
    desktopManager = {
      plasma6 = {
        enable = true;
      };
    };
    displayManager = {
      plasma-login-manager = {
        enable = true;
      };
      # noctalia-greeter = {
      #   enable = true;
      # };
    };
    gnome = {
      gnome-keyring = {
        enable = true;
      };
    };
    tlp = {
      enable = true;
      pd = {
        enable = true;
      };
    };
    btrfs = {
      autoScrub = {
        enable = true;
        interval = "weekly";
      };
    };
    ollama = {
      enable = true;
      syncModels = true;
      loadModels = [
        "gemma3:270m-it-qat"
      ];
    };
    pipewire = {
      enable = true;
      alsa = {
        enable = true;
      };
      pulse = {
        enable = true;
      };
      jack = {
        enable = true;
      };
    };
    dnscrypt-proxy = {
      enable = true;
      settings = {
        listen_addresses = [
          "127.0.0.1:53"
          "[::1]:53"
        ];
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
        bootstrap_resolvers = [
          "9.9.9.9:53"
        ];
        netprobe_address = "9.9.9.9:53";
      };
    };
  };

  programs = {
    bash = {
      enable = false;
    };
    bandwhich = {
      enable = true;
    };
    htop = {
      enable = true;
    };
    iftop = {
      enable = true;
    };
    iotop = {
      enable = true;
    };
    lazygit = {
      enable = true;
    };
    less = {
      enable = true;
    };
    partition-manager = {
      enable = true;
    };
    screen = {
      enable = true;
    };
    starship = {
      enable = true;
    };
    tmux = {
      enable = true;
    };
    zoxide = {
      enable = true;
    };
    xwayland = {
      enable = true;
    };
    niri = {
      enable = true;
    };
    # waybar = {
    #   enable = true;
    # };
    chromium = {
      enable = true;
      enablePlasmaBrowserIntegration = true;
    };
    nano = {
      enable = true;
      syntaxHighlight = true;
    };
    obs-studio = {
      enable = true;
      enableVirtualCamera = true;
    };
    kde-pim = {
      enable = true;
      kmail = true;
      kontact = true;
      merkuro = true;
    };
    noctalia = {
      enable = true;
      recommendedServices = {
        enable = true;
      };
      systemd = {
        enable = true;
      };
    };
    git = {
      enable = true;
      package = pkgs.gitFull;
      lfs = {
        enable = true;
      };
    };
    atuin = {
      enable = true;
      settings = {
        dialect = "us";
        enter_accept = true;
        style = "auto";
        workspaces = true;
      };
    };
    bat = {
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
    zsh = {
      enable = true;
      enableCompletion = true;
      enableGlobalCompInit = true;
      enableLsColors = true;
      autosuggestions = {
        enable = true;
        async = true;
      };
      syntaxHighlighting = {
        enable = true;
      };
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
    users = {
      "prbzrg" = {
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
  };

  environment = {
    enableAllTerminfo = true;
    homeBinInPath = true;
    localBinInPath = true;
    sessionVariables = {
      LIBVA_DRIVER_NAME = "iHD";
      NIXOS_OZONE_WL = "1";
      VDPAU_DRIVER = "va_gl";
    };
    shells = [
      pkgs.zsh
    ];
    systemPackages = [
      # pkgs.fuzzel
      # pkgs.mako
      # pkgs.swaybg
      # pkgs.swayidle
      # pkgs.swaylock
      pkgs.acpi
      pkgs.alacritty
      pkgs.brave
      pkgs.btop
      pkgs.byobu
      pkgs.coreutils-full
      pkgs.curlFull
      pkgs.ddcutil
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
      pkgs.imv
      pkgs.jabref
      pkgs.julia
      pkgs.kdePackages.calligra
      pkgs.kdePackages.dragon
      pkgs.kdePackages.falkon
      pkgs.kdePackages.kaddressbook
      pkgs.kdePackages.kalarm
      pkgs.kdePackages.kcalc
      pkgs.kdePackages.kdenlive
      pkgs.kdePackages.kget
      pkgs.kdePackages.kjournald
      pkgs.kdePackages.kmail
      pkgs.kdePackages.kompare
      pkgs.kdePackages.konqueror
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
      pkgs.remind
      pkgs.ripgrep
      pkgs.ripgrep-all
      pkgs.sdparm
      pkgs.smartmontools
      pkgs.smplayer
      pkgs.sound-theme-freedesktop
      pkgs.tig
      pkgs.timg
      pkgs.tor-browser
      pkgs.tree
      pkgs.usbutils
      pkgs.util-linux
      pkgs.wget
      pkgs.which
      pkgs.xwayland-satellite
      pkgs.zenith
      pkgs.zstd
    ];
  };

  nixpkgs = {
    config = {
      allowUnfree = true;
    };
  };

  nix = {
    settings = {
      auto-optimise-store = true;
      experimental-features = [
        "flakes"
        "nix-command"
      ];
    };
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
      flake = "/etc/nixos";
      flags = [
        "--upgrade-all"
      ];
    };
  };
}
