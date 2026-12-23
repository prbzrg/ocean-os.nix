# Upgrade OS

## Upgrade

```
sudo nixos-rebuild boot --refresh --flake github:prbzrg/ocean-os.nix#ocean-os

sudo reboot
```

or do this

```
sudo nixos-rebuild switch --refresh --flake github:prbzrg/ocean-os.nix#ocean-os
```
