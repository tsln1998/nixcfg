{
  lib,
  config,
  tools,
  ...
}:
let
  inherit (config.fonts.fontconfig) defaultFonts;
in
{
  imports =
    map tools.relative [
      "profiles/home/nixos/i18n"
    ]
    ++ tools.parent ./.
    ++ tools.files ./.;

  programs.konsole = {
    enable = true;
    defaultProfile = "Default";

    ui = {
      colorScheme = "BreezeDark";
    };

    extraConfig = {
      General = {
        ConfigVersion = 1;
      };
      MainWindow = {
        MenuBar = "Enabled";
      };
    };

    profiles = {
      Default = {
        font = {
          name = lib.head defaultFonts.monospace;
          size = 11;
        };
      };
    };
  };

  programs.plasma.launchers = {
    icontasks = lib.mkOrder 50 [ "applications:org.kde.konsole.desktop" ];
    kickoff = lib.mkOrder 50 [ "org.kde.konsole.desktop" ];
  };
}
