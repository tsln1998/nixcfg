{
  pkgs,
  lib,
  tools,
  ...
}:
{
  imports = tools.parent ./. ++ tools.files ./.;

  home.packages = [
    pkgs.openidea
  ];

  programs.plasma.launchers = {
    icontasks = lib.mkOrder 67 [ "applications:OpenIDEA.desktop" ];
    kickoff = lib.mkOrder 67 [ "OpenIDEA.desktop" ];
  };
}
