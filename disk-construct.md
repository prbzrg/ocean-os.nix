# Disk Construct

## Partitions

### Disk 1

```
template: priority
    mountpoint
    type
    name
1
    /boot
    vfat
    bootpart
2
    none
    btrfs
    rootpart
3
    none
    linux-swap
    swappart
```

```
rootpart:
template: priority
    mountpoint
    subvol
1
    /
    rootvol
2
    /nix
    nixvol
3
    /home
    homevol
4
    /swap
    swapvol
```

### Disk 2

```
template: priority
    mountpoint
    type
    name
1
    none
    btrfs
    datapart
```

```
datapart:
template: priority
    mountpoint
    subvol
1
    /data
    datavol
```


## Commands

### Disk 1

```
parted /dev/sda mklabel gpt
parted /dev/sda mkpart bootpart fat32 1MB 1GB
parted /dev/sda mkpart rootpart btrfs 1GB -48GB
parted /dev/sda mkpart swappart linux-swap -48GB 100%
parted /dev/sda set 1 esp on
```

```
mkfs.fat -F 32 -n bootpart /dev/sda1
mkfs.btrfs --label rootpart /dev/sda2
mkswap --label swappart /dev/sda3
```

```
mount --types btrfs --options defaults,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root /dev/disk/by-label/rootpart /mnt
btrfs subvolume create /mnt/rootvol
btrfs subvolume create /mnt/nixvol
btrfs subvolume create /mnt/homevol
btrfs subvolume create /mnt/swapvol
umount /mnt
```

```
mount --types btrfs --options defaults,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,subvol=rootvol,compress=zstd:-1 /dev/disk/by-label/rootpart /mnt
mount --types btrfs --options defaults,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,subvol=nixvol,compress=zstd:-1,noatime /dev/disk/by-label/rootpart /mnt/nix
mount --types btrfs --options defaults,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,subvol=homevol,compress=zstd:-1 /dev/disk/by-label/rootpart /mnt/home
mount --types btrfs --options defaults,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,subvol=swapvol,noatime /dev/disk/by-label/rootpart /mnt/swap

mount --types vfat --options defaults,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,umask=0022 /dev/disk/by-label/bootpart /mnt/boot

swapon /dev/disk/by-label/swappart
```

### Disk 2

```
parted /dev/sdb mklabel gpt
parted /dev/sdb mkpart datapart btrfs 1MB 100%
```

```
mkfs.btrfs --label datapart /dev/sdb1
```

```
mount --types btrfs --options defaults,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root /dev/disk/by-label/datapart /mnt/data
btrfs subvolume create /mnt/data/datavol
umount /mnt/data
```

```
mount --types btrfs --options defaults,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,subvol=datavol,compress-force=zstd:15 /dev/disk/by-label/datapart /mnt/data
```

### After Install

```
chgrp --recursive users /data
chown --recursive prbzrg:users /data
```
