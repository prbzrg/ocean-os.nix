# Install OS

## Clone the repository

```
git clone https://github.com/prbzrg/ocean-os.nix.git

rm /home/nixos/ocean-os.nix/flake.lock
rm /home/nixos/ocean-os.nix/hardware-configuration.nix
rm -r /home/nixos/ocean-os.nix/.git
```

## Go Root

```
sudo -i
```

## Storage

See `disk-construct.md`

## Install

```
nixos-generate-config --flake --no-filesystems --kernel latest --root /mnt
cp -r /home/nixos/ocean-os.nix/* /mnt/etc/nixos/

nixos-install --flake /etc/nixos#ocean-os

nixos-enter --root /mnt -c 'passwd prbzrg'
nixos-enter --root /mnt -c 'passwd prbzrgnext'

reboot
```
