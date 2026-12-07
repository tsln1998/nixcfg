{ lib, ... }: {
  programs.zed-editor = {
    enable = true;
  };

  programs.plasma.launchers = {
    icontasks = lib.mkOrder 65 [ "applications:dev.zed.Zed.desktop" ];
    kickoff = lib.mkOrder 65 [ "dev.zed.Zed.desktop" ];
  };
}
