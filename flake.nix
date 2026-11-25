{
  description = "Configuration For NixOS by Hossein Pourbozorg";

  inputs = {
    nixpkgs = {
      # url = "https://mirror.nju.edu.cn/nix-channels/nixos-unstable/nixexprs.tar.zst";
      # url = "https://mirror.nyist.edu.cn/nix-channels/nixos-unstable/nixexprs.tar.zst";
      # url = "https://mirror.sjtu.edu.cn/nix-channels/nixos-unstable/nixexprs.tar.zst";
      # url = "https://mirrors.ha.edu.cn/nix-channels/nixos-unstable/nixexprs.tar.zst";
      # url = "https://mirrors.nju.edu.cn/nix-channels/nixos-unstable/nixexprs.tar.zst";
      # url = "https://mirrors.sjtug.sjtu.edu.cn/nix-channels/nixos-unstable/nixexprs.tar.zst";
      # url = "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/nixos-unstable/nixexprs.tar.zst";
      # url = "https://mirrors.ustc.edu.cn/nix-channels/nixos-unstable/nixexprs.tar.zst";
      # url = "https://mirrors.zju.edu.cn/nix-channels/nixos-unstable/nixexprs.tar.zst";
      # url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
      # url = "channel:nixos-unstable";
      url = "github:NixOS/nixpkgs/nixos-unstable";
    };
  };

  outputs = inputs@{ self, nixpkgs, ... }: {
    nixosConfigurations = {
      ocean-os = nixpkgs.lib.nixosSystem {
        modules = [
          ./configuration.nix
        ];
      };
    };
  };
}
