{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    fileSystems = {
      "/data-2" = {
        label = "rootpart-2";
        fsType = "btrfs";
        options = [
          "defaults"
          "noatime"
          "subvol=datavol"
          "compress-force=zstd:15"
        ];
      };
      "/swap-2" = {
        label = "rootpart-2";
        fsType = "btrfs";
        options = [
          "defaults"
          "noatime"
          "subvol=swapvol"
        ];
      };
      "/emptyboot-2" = {
        label = "bootpart-2";
        fsType = "vfat";
        options = [
          "defaults"
          "noatime"
          "umask=0022"
        ];
      };
    };

    swapDevices = [
      {
        label = "swappart-2";
        options = [
          "defaults"
          "noatime"
        ];
      }
      {
        device = "/swap-2/swapfile";
        size = 32 * 1024;
      }
    ];
  };

  meta = {
  };
}
