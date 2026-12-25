{
  lib,
  pkgs,
  tools,
  overlays,
  ...
}:
{
  imports = tools.files ./.;

  nix = {
    package = lib.mkDefault pkgs.lixPackageSets.stable.lix;

    settings = {
      substituters = [
        "https://cache.nixos.org"
        "https://mirrors.ustc.edu.cn/nix-channels/store"
        "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
      ];
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      warn-dirty = false;
      keep-outputs = true;
      keep-derivations = true;
    };

    gc = {
      automatic = true;
      options = "--delete-older-than 7d";
    };
  };

  nixpkgs.overlays = overlays;
}
