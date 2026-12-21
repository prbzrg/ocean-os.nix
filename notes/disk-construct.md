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
    bootpart-1
2
    none
    btrfs
    rootpart-1
3
    none
    linux-swap
    swappart-1
```

```
rootpart-1:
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
    /data-1
    datavol
5
    /swap-1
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
    vfat
    bootpart-2
2
    none
    btrfs
    rootpart-2
3
    none
    linux-swap
    swappart-2
```

```
rootpart-2:
template: priority
    mountpoint
    subvol
1
    /data-2
    datavol
2
    /swap-2
    swapvol
```

## Commands

### Disks - Get Names

```
lsblk
```

### Disk 1 - Create

```
parted /dev/nvme0n1 -- mklabel gpt

parted /dev/nvme0n1 -- mkpart bootpart-1 fat32 1MiB 1GiB

parted /dev/nvme0n1 -- mkpart rootpart-1 btrfs 1GiB -32GiB

parted /dev/nvme0n1 -- mkpart swappart-1 linux-swap -32GiB 100%

parted /dev/nvme0n1 -- set 1 esp on
```

```
mkfs.fat -F 32 -n bootpart-1 /dev/nvme0n1p1

mkfs.btrfs --checksum xxhash --metadata dup --data single --label rootpart-1 /dev/nvme0n1p2

mkswap --label swappart-1 /dev/nvme0n1p3
```

### Disk 2 - Create

```
parted /dev/sda -- mklabel gpt

parted /dev/sda -- mkpart bootpart-2 fat32 1MiB 1GiB

parted /dev/sda -- mkpart rootpart-2 btrfs 1GiB -32GiB

parted /dev/sda -- mkpart swappart-2 linux-swap -32GiB 100%
```

```
mkfs.fat -F 32 -n bootpart-2 /dev/sda1

mkfs.btrfs --checksum xxhash --metadata dup --data single --label rootpart-2 /dev/sda2

mkswap --label swappart-2 /dev/sda3
```

### Disk 1 - Subvolumes

```
mount --types btrfs --options defaults,noatime,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root /dev/disk/by-label/rootpart-1 /mnt

btrfs subvolume create /mnt/rootvol

btrfs subvolume create /mnt/nixvol

btrfs subvolume create /mnt/homevol

btrfs subvolume create /mnt/datavol

btrfs subvolume create /mnt/swapvol

umount /mnt
```

### Disk 2 - Subvolumes

```
mount --types btrfs --options defaults,noatime,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root /dev/disk/by-label/rootpart-2 /mnt

btrfs subvolume create /mnt/datavol

btrfs subvolume create /mnt/swapvol

umount /mnt
```

### Disk 1 - Mounts

```
mount --types btrfs --options defaults,noatime,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,subvol=rootvol,compress=zstd:-1 /dev/disk/by-label/rootpart-1 /mnt

mount --types btrfs --options defaults,noatime,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,subvol=nixvol,compress=zstd:-1 /dev/disk/by-label/rootpart-1 /mnt/nix

mount --types btrfs --options defaults,noatime,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,subvol=homevol,compress=zstd:-1 /dev/disk/by-label/rootpart-1 /mnt/home

mount --types btrfs --options defaults,noatime,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,subvol=datavol,compress-force=zstd:15 /dev/disk/by-label/rootpart-1 /mnt/data-1

mount --types btrfs --options defaults,noatime,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,subvol=swapvol /dev/disk/by-label/rootpart-1 /mnt/swap-1

mount --types vfat --options defaults,noatime,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,umask=0022 /dev/disk/by-label/bootpart-1 /mnt/boot

swapon /dev/disk/by-label/swappart-1
```

### Disk 2 - Mounts

```
mount --types btrfs --options defaults,noatime,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,subvol=datavol,compress-force=zstd:15 /dev/disk/by-label/rootpart-2 /mnt/data-2

mount --types btrfs --options defaults,noatime,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,subvol=swapvol /dev/disk/by-label/rootpart-2 /mnt/swap-2

mount --types vfat --options defaults,noatime,X-mount.mkdir=0755,X-mount.mode=0755,X-mount.owner=root,X-mount.group=root,umask=0022 /dev/disk/by-label/bootpart-2 /mnt/emptyboot-2

swapon /dev/disk/by-label/swappart-2
```

### After Install

```
chgrp --recursive users /data-1

chown --recursive prbzrg:users /data-1

chmod --recursive 755 /data-1

chgrp --recursive users /data-2

chown --recursive prbzrg:users /data-2

chmod --recursive 755 /data-2
```
