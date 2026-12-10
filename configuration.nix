{ config, pkgs, lib, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./configuration-new.nix
  ];

  security = {
    sudo = {
      enable = true;
      keepTerminfo = true;
      wheelNeedsPassword = true;
    };
    polkit = {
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
      pkgs.drawy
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
      pkgs.hunspellDicts.all
      pkgs.hyphen
      pkgs.hyphenDicts.all
      pkgs.imv
      pkgs.inetutils
      pkgs.jabref
      pkgs.kdePackages.akonadi
      pkgs.kdePackages.akonadi-calendar
      pkgs.kdePackages.akonadi-calendar-tools
      pkgs.kdePackages.akonadi-contacts
      pkgs.kdePackages.akonadi-import-wizard
      pkgs.kdePackages.akonadi-mime
      pkgs.kdePackages.akonadi-search
      pkgs.kdePackages.akonadiconsole
      pkgs.kdePackages.akregator
      pkgs.kdePackages.ark
      pkgs.kdePackages.calligra
      pkgs.kdePackages.dolphin
      pkgs.kdePackages.dolphin-plugins
      pkgs.kdePackages.dragon
      pkgs.kdePackages.falkon
      pkgs.kdePackages.filelight
      pkgs.kdePackages.ghostwriter
      pkgs.kdePackages.gwenview
      pkgs.kdePackages.kaddressbook
      pkgs.kdePackages.kaddressbook
      pkgs.kdePackages.kalarm
      pkgs.kdePackages.kalm
      pkgs.kdePackages.kamoso
      pkgs.kdePackages.kcalc
      pkgs.kdePackages.kdenlive
      pkgs.kdePackages.kdepim-addons
      pkgs.kdePackages.kfind
      pkgs.kdePackages.kget
      pkgs.kdePackages.kjournald
      pkgs.kdePackages.kmix
      pkgs.kdePackages.kmix
      pkgs.kdePackages.kolourpaint
      pkgs.kdePackages.kompare
      pkgs.kdePackages.konqueror
      pkgs.kdePackages.korganizer
      pkgs.kdePackages.ksystemlog
      pkgs.kdePackages.ktorrent
      pkgs.kdePackages.marknote
      pkgs.kdePackages.okular
      pkgs.kdePackages.spectacle
      pkgs.kdePackages.sweeper
      pkgs.kdePackages.yakuake
      pkgs.kdePackages.zanshin
      pkgs.kdiff3
      pkgs.khal
      pkgs.kmymoney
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
      pkgs.rsibreak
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
