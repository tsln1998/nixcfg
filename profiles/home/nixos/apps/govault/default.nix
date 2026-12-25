{ pkgs, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  home.packages = [
    pkgs.govault
  ];

  xdg.autostart = {
    enable = true;
    entries = [
      "${pkgs.govault}/share/applications/dev.txchen.govault.desktop"
    ];
  };
}
