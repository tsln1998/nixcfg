{ lib, pkgs, ... }:
{
  programs.vscode = {
    enable = true;
    package = pkgs.vscode;

    profiles = {
      default = {
        userSettings = {
          # Disable GPU acceleration
          "terminal.integrated.gpuAcceleration" = lib.mkDefault "off";
        };
      };
    };
  };

  programs.plasma.launchers = {
    icontasks = lib.mkOrder 70 [ "applications:code.desktop" ];
    kickoff = lib.mkOrder 70 [ "code.desktop" ];
  };
}
