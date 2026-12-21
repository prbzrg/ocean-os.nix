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
sudo nixos-rebuild boot --flake /root/ocean-os.nix#ocean-os

sudo reboot
```

or do this

```
sudo nixos-rebuild switch --flake /root/ocean-os.nix#ocean-os
```
