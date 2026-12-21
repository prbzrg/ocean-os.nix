{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = {
    fileSystems = {
      "/" = {
        device = "/dev/disk/by-uuid/18fe7db7-1eb5-4294-838f-a38809c3deaa";
        fsType = "btrfs";
        options = [
          "defaults"
          "noatime"
          "compress=zstd:-1"
        ];
      };
      "/nix" = {
        device = "/dev/disk/by-uuid/18fe7db7-1eb5-4294-838f-a38809c3deaa";
        fsType = "btrfs";
        options = [
          "defaults"
          "noatime"
          "subvol=nix"
          "compress=zstd:-1"
        ];
      };
      "/home" = {
        device = "/dev/disk/by-uuid/18fe7db7-1eb5-4294-838f-a38809c3deaa";
        fsType = "btrfs";
        options = [
          "defaults"
          "noatime"
          "subvol=home"
          "compress=zstd:-1"
        ];
      };
      "/data" = {
        device = "/dev/disk/by-uuid/18fe7db7-1eb5-4294-838f-a38809c3deaa";
        fsType = "btrfs";
        options = [
          "defaults"
          "noatime"
          "subvol=datavol"
          "compress-force=zstd:15"
        ];
      };
      "/swap" = {
        device = "/dev/disk/by-uuid/18fe7db7-1eb5-4294-838f-a38809c3deaa";
        fsType = "btrfs";
        options = [
          "defaults"
          "noatime"
          "subvol=swap"
        ];
      };
      "/boot" = {
        device = "/dev/disk/by-uuid/A8CA-3A82";
        fsType = "vfat";
        options = [
          "defaults"
          "noatime"
          "umask=0022"
        ];
      };
      "/media/sf_SharedWvb" = {
        device = "SharedWvb";
        fsType = "vboxsf";
      };
    };

    swapDevices = [
      {
        device = "/dev/disk/by-uuid/6b00cbfb-a446-430f-863e-418f86d507b1";
        discardPolicy = "both";
        options = [
          "defaults"
          "noatime"
        ];
      }
      {
        device = "/swap/swapfile";
        discardPolicy = "both";
        size = 8 * 1024;
      }
    ];
  };

  meta = {
  };
}
