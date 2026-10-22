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
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
    usbStorage = {
      manageShutdown = true;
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
      pkgs.kdePackages.calligra
      pkgs.kdePackages.dragon
      pkgs.kdePackages.falkon
      pkgs.kdePackages.kaddressbook
      pkgs.kdePackages.kalarm
      pkgs.kdePackages.kamoso
      pkgs.kdePackages.kcalc
      pkgs.kdePackages.kdenlive
      pkgs.kdePackages.kget
      pkgs.kdePackages.kjournald
      pkgs.kdePackages.kmix
      pkgs.kdePackages.kompare
      pkgs.kdePackages.konqueror
      pkgs.kdePackages.korganizer
      pkgs.kdePackages.ksystemlog
      pkgs.kdePackages.ktorrent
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
}
