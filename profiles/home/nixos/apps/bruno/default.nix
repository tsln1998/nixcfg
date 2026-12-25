{
  pkgs,
  lib,
  tools,
  ...
}:
{
  imports = tools.parent ./. ++ tools.files ./.;

  home.packages = [
    pkgs.bruno
  ];

  programs.plasma.launchers.kickoff = lib.mkOrder 90 [ "bruno.desktop" ];
}
