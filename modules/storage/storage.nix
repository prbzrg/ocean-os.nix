{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    fileSystems = {
      "/" = {
        label = "rootpart-1";
        fsType = "btrfs";
        options = [
          "defaults"
          "subvol=rootvol"
          "compress=zstd:-1"
        ];
      };
      "/nix" = {
        label = "rootpart-1";
        fsType = "btrfs";
        options = [
          "defaults"
          "subvol=nixvol"
          "compress=zstd:-1"
          "noatime"
        ];
      };
      "/home" = {
        label = "rootpart-1";
        fsType = "btrfs";
        options = [
          "defaults"
          "subvol=homevol"
          "compress=zstd:-1"
        ];
      };
      "/data-1" = {
        label = "rootpart-1";
        fsType = "btrfs";
        options = [
          "defaults"
          "subvol=datavol"
          "compress-force=zstd:15"
        ];
      };
      "/data-2" = {
        label = "rootpart-2";
        fsType = "btrfs";
        options = [
          "defaults"
          "subvol=datavol"
          "compress-force=zstd:15"
        ];
      };
      "/swap-1" = {
        label = "rootpart-1";
        fsType = "btrfs";
        options = [
          "defaults"
          "subvol=swapvol"
          "noatime"
        ];
      };
      "/swap-2" = {
        label = "rootpart-2";
        fsType = "btrfs";
        options = [
          "defaults"
          "subvol=swapvol"
          "noatime"
        ];
      };
      "/boot" = {
        label = "bootpart-1";
        fsType = "vfat";
        options = [
          "defaults"
          "umask=0022"
        ];
      };
    };

    swapDevices = [
      {
        label = "swappart-1";
        discardPolicy = "both";
        options = [
          "defaults"
        ];
      }
      {
        device = "/swap-1/swapfile";
        discardPolicy = "both";
        size = 32 * 1024;
      }
      {
        label = "swappart-2";
        options = [
          "defaults"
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
