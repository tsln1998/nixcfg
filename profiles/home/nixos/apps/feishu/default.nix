{
  pkgs,
  lib,
  tools,
  ...
}:
{
  imports = tools.parent ./. ++ tools.files ./.;

  nixpkgs.config.allowUnfreePackages = [ "feishu" ];

  home.packages = [
    pkgs.feishu
  ];

  programs.plasma.launchers.kickoff = lib.mkOrder 110 [ "bytedance-feishu.desktop" ];
}
