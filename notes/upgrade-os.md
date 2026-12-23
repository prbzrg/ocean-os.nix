# Upgrade OS

## Upgrade

```
sudo nixos-rebuild boot --flake github:prbzrg/ocean-os.nix#ocean-os

sudo reboot
```

or do this

```
sudo nixos-rebuild switch --flake github:prbzrg/ocean-os.nix#ocean-os
```
