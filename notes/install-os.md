# Install OS

## Clone the repository

```
git clone https://github.com/prbzrg/ocean-os.nix.git

rm /home/nixos/ocean-os.nix/flake.lock
rm /home/nixos/ocean-os.nix/hardware-configuration.nix
rm -rf /home/nixos/ocean-os.nix/.git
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
cd /mnt/etc/nixos/
nix --extra-experimental-features nix-command --extra-experimental-features flakes flake update

nixos-install --flake /mnt/etc/nixos#ocean-os

nixos-enter --root /mnt --command 'passwd prbzrg'
nixos-enter --root /mnt --command 'passwd prbzrgnext'

reboot
```
