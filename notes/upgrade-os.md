# Upgrade OS

## Clone the repository

```
sudo -i

git clone https://github.com/prbzrg/ocean-os.nix.git

exit
```

## Upgrade

```
sudo git -C /root/ocean-os.nix pull
```

```
nixos-rebuild boot --flake /root/ocean-os.nix#ocean-os

reboot
```

or do this

```
nixos-rebuild switch --flake /root/ocean-os.nix#ocean-os
```
