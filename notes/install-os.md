# Install OS

## Go Root

```
sudo -i
```

## Storage

See `disk-construct.md`

## Install

```
nixos-generate-config --flake --root /mnt

nixos-install --flake /etc/nixos#nixos

nixos-enter --root /mnt -c 'passwd prbzrg'
nixos-enter --root /mnt -c 'passwd prbzrgnext'

reboot
```
