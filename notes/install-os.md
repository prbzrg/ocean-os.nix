# Install OS

## Clone the repository

```
git clone https://github.com/prbzrg/ocean-os.nix.git

rm ~/ocean-os.nix/flake.lock
rm ~/ocean-os.nix/hardware-configuration.nix
rm -r ~/ocean-os.nix/.git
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
cp -r ~/ocean-os.nix/ /etc/nixos/

nixos-install --flake /etc/nixos#nixos

nixos-enter --root /mnt -c 'passwd prbzrg'
nixos-enter --root /mnt -c 'passwd prbzrgnext'

reboot
```
