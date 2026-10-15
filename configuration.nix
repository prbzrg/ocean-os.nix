{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./configuration-new.nix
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
    zswap = {
      enable = true;
      compressor = "zstd";
    };
    kernelPackages = pkgs.linuxPackages_latest;
    kernelParams = [
      "i915.enable_guc=3"
    ];
  };

  console = {
    enable = true;
    keyMap = "us";
  };

  fonts = {
    enableDefaultPackages = true;
    fontDir = {
      enable = true;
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
  };

  hardware = {
    enableAllFirmware = true;
    enableAllHardware = true;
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
    colord = {
      enable = true;
    };
    # smartd = {
    #   enable = true;
    # };
    fwupd = {
      enable = true;
    };
    openssh = {
      enable = true;
    };
    printing = {
      enable = true;     
      drivers = [
        pkgs.hplipWithPlugin
      ];
      cups-pdf = {
        enable = true;
      };
    };
    fstrim = {
      enable = true;
      interval = "weekly";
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
  };

  programs = {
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
    screen = {
      enable = true;
    };
    tmux = {
      enable = true;
    };
    xwayland = {
      enable = true;
    };
    chromium = {
      enable = true;
    };
    nano = {
      enable = true;
      syntaxHighlight = true;
    };
    obs-studio = {
      enable = true;
      enableVirtualCamera = true;
    };
    git = {
      enable = true;
      package = pkgs.gitFull;
      lfs = {
        enable = true;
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
    users = {
      "prbzrg" = {
        description = "Hossein Pourbozorg";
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

  environment = {
    enableAllTerminfo = true;
    homeBinInPath = true;
    localBinInPath = true;
    sessionVariables = {
      LIBVA_DRIVER_NAME = "iHD";
      VDPAU_DRIVER = "va_gl";
    };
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
      pkgs.duckdb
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
      flake = "/root/ocean-os.nix#ocean-os";
    };
  };
}
