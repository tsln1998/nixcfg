{
  pkgs,
  lib,
  tools,
  ...
}:
{
  imports = tools.parent ./. ++ tools.files ./.;

  home.packages = [
    pkgs.beekeeper-studio
  ];

  programs.plasma.launchers.kickoff = lib.mkOrder 100 [ "beekeeper-studio.desktop" ];
}
