{ lib, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.plasma.launchers = {
    icontasks = lib.mkMerge [
      (lib.mkOrder 30 [ "applications:org.kde.dolphin.desktop" ])
      (lib.mkOrder 60 [ "applications:org.kde.spectacle.desktop" ])
    ];

    kickoff = lib.mkMerge [
      (lib.mkOrder 30 [ "org.kde.dolphin.desktop" ])
      (lib.mkOrder 60 [ "org.kde.spectacle.desktop" ])
    ];
  };
}
