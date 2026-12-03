{ config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./configuration-new.nix
  ];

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

  location = {
    provider = "geoclue2";
  };

  security = {
    sudo = {
      enable = true;
      keepTerminfo = true;
      wheelNeedsPassword = true;
    };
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
    irqbalance = {
      enable = true;
    };
    vnstat = {
      enable = true;
    };
    geoclue2 = {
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
    ollama = {
      enable = true;
      syncModels = true;
      loadModels = [
        "gemma3:270m-it-qat"
      ];
    };
    pipewire = {
      enable = true;
      audio = {
        enable = true;
      };
      alsa = {
        enable = true;
      };
      pulse = {
        enable = true;
      };
      wireplumber = {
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
    wavemon = {
      enable = true;
    };
    trippy = {
      enable = true;
    };
    mtr = {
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
    yazi = {
      enable = true;
    };
    chromium = {
      enable = true;
      extensions = [
        "ghbmnnjooekpmoecnnnilnnbdlolhkhi" # Google Docs Offline
      ];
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

  environment = {
    enableAllTerminfo = true;
    homeBinInPath = true;
    localBinInPath = true;
    systemPackages = [
      pkgs.acpi
      pkgs.bind
      pkgs.bottom
      pkgs.browsh
      pkgs.btop
      pkgs.byobu
      pkgs.calibre
      pkgs.chawan
      pkgs.chromium
      pkgs.coreutils-full
      pkgs.curlFull
      pkgs.delta
      pkgs.difftastic
      pkgs.diffutils
      pkgs.dmidecode
      pkgs.duckdb
      pkgs.duf
      pkgs.dust
      pkgs.elinks
      pkgs.entr
      pkgs.ethtool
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
      pkgs.gtop
      pkgs.haruna
      pkgs.hdparm
      pkgs.hunspell
      pkgs.hunspellDicts.en_US
      pkgs.hunspellDicts.es_ES
      pkgs.hunspellDicts.fa_IR
      pkgs.hyphenDicts.en_US
      pkgs.hyphenDicts.es_ES
      pkgs.imv
      pkgs.inetutils
      pkgs.jabref
      pkgs.kdePackages.calligra
      pkgs.kdePackages.dragon
      pkgs.kdePackages.falkon
      pkgs.kdePackages.kaddressbook
      pkgs.kdePackages.kalarm
      pkgs.kdePackages.kamoso
      pkgs.kdePackages.kcalc
      pkgs.kdePackages.kdenlive
      pkgs.kdePackages.kfind
      pkgs.kdePackages.kget
      pkgs.kdePackages.kjournald
      pkgs.kdePackages.kmix
      pkgs.kdePackages.kompare
      pkgs.kdePackages.konqueror
      pkgs.kdePackages.korganizer
      pkgs.kdePackages.ksystemlog
      pkgs.kdePackages.ktorrent
      pkgs.kdiff3
      pkgs.khal
      pkgs.krita
      pkgs.ktimetracker
      pkgs.libreoffice-qt
      pkgs.links2
      pkgs.lm_sensors
      pkgs.lnav
      pkgs.lsd
      pkgs.lshw
      pkgs.lynx
      pkgs.mc
      pkgs.mcat
      pkgs.mdfried
      pkgs.micro-full
      pkgs.mpv
      pkgs.nethogs
      pkgs.nvitop
      pkgs.nvme-cli
      pkgs.nvtopPackages.full
      pkgs.opencode
      pkgs.opencode-desktop
      pkgs.pandoc
      pkgs.pciutils
      pkgs.posting
      pkgs.remind
      pkgs.ripgrep
      pkgs.ripgrep-all
      pkgs.sdparm
      pkgs.smartmontools
      pkgs.smplayer
      pkgs.surge-downloader
      pkgs.tig
      pkgs.timg
      pkgs.tor-browser
      pkgs.tree
      pkgs.tuner
      pkgs.usbutils
      pkgs.util-linux
      pkgs.w3m-full
      pkgs.wget
      pkgs.which
      pkgs.wtfutil
      pkgs.zenith
      pkgs.zstd
    ];
  };
}
