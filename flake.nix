{
  description = "Configuration For NixOS by Hossein Pourbozorg";

  inputs = {
    nixpkgs = {
      url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
      # url = "channel:nixos-26.05";
      # url = "github:NixOS/nixpkgs/nixos-26.05";
    };
  };

  outputs = inputs@{ self, nixpkgs, ... }: {
    nixosConfigurations = {
      nixos = nixpkgs.lib.nixosSystem {
        modules = [
          ./configuration.nix
        ];
      };
    };
  };
}
