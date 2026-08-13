{ config, pkgs, ... }:
{
  fileSystems = {
    "/" = {
      label = "rootpart";
      fsType = "btrfs";
      options = [ "subvol=rootvol" "compress=zstd:-1" ];
    };
    "/nix" = {
      label = "rootpart";
      fsType = "btrfs";
      options = [ "subvol=nixvol" "compress=zstd:-1" "noatime" ];
    };
    "/home" = {
      label = "rootpart";
      fsType = "btrfs";
      options = [ "subvol=homevol" "compress=zstd:-1" ];
    };
    "/swap" = {
      label = "rootpart";
      fsType = "btrfs";
      options = [ "subvol=swapvol" "noatime" ];
    };
    "/boot" = {
      label = "bootpart";
      fsType = "vfat";
      options = [ "umask=0077" ];
    };
    "/data" = {
      label = "datapart";
      fsType = "btrfs";
      options = [ "subvol=datavol" "compress-force=zstd:15" ];
    };
  }

  swapDevices = [
    {
      label = "swappart";
    }
    {
      device = "/swap/swapfile";
      size = 48*1024;
    }
  ];
}
