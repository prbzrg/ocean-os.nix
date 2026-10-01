{ config, pkgs, ... }:

{
  fileSystems = {
    "/" = {
      label = "rootpart";
      fsType = "btrfs";
      options = [
        "defaults"
        "subvol=rootvol"
        "compress=zstd:-1"
      ];
    };
    "/nix" = {
      label = "rootpart";
      fsType = "btrfs";
      options = [
        "defaults"
        "subvol=nixvol"
        "compress=zstd:-1"
        "noatime"
      ];
    };
    "/home" = {
      label = "rootpart";
      fsType = "btrfs";
      options = [
        "defaults"
        "subvol=homevol"
        "compress=zstd:-1"
      ];
    };
    "/swap" = {
      label = "rootpart";
      fsType = "btrfs";
      options = [
        "defaults"
        "subvol=swapvol"
        "noatime"
      ];
    };
    "/boot" = {
      label = "bootpart";
      fsType = "vfat";
      options = [
        "defaults"
        "umask=0022"
      ];
    };
    "/data" = {
      label = "datapart";
      fsType = "btrfs";
      options = [
        "defaults"
        "subvol=datavol"
        "compress-force=zstd:15"
      ];
    };
  }

  swapDevices = [
    {
      label = "swappart";
      discardPolicy = "both";
      options = [
        "defaults"
      ];
    }
    {
      device = "/swap/swapfile";
      discardPolicy = "both";
      size = 48*1024;
    }
  ];
}
