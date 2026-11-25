{ config, pkgs, lib, ... }:

{
  imports = [
  ];

  options = {
  };

  config = lib.mkIf config.ocean-os.china-cache {
    nix = {
      settings = {
        substituters = [
          "https://mirror.nju.edu.cn/nix-channels/store"
          "https://mirror.nyist.edu.cn/nix-channels/store"
          "https://mirror.sjtu.edu.cn/nix-channels/store"
          "https://mirrors.ha.edu.cn/nix-channels/store"
          "https://mirrors.nju.edu.cn/nix-channels/store"
          "https://mirrors.sjtug.sjtu.edu.cn/nix-channels/store"
          "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
          "https://mirrors.ustc.edu.cn/nix-channels/store"
          "https://mirrors.zju.edu.cn/nix-channels/store"
        ];
      };
    };
  };

  meta = {
  };
}
