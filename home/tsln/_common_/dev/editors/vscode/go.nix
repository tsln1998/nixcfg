{
  pkgs,
  config,
  # Shared profile helper
  _vsc_profile,
  ...
}:
let
  inherit (config.programs.vscode.profiles) default;
in
{
  programs.vscode.profiles.Go = _vsc_profile (
    with pkgs.vscode-extensions;
    {
      extensions = (default.extensions or [ ]) ++ [
        golang.go
        bufbuild.vscode-buf
        openfga.openfga-vscode
      ];
      userSettings = (default.userSettings or { }) // {
        "go.showWelcome" = false;
        "go.diagnostic.vulncheck" = "Off";
        "go.toolsManagement.autoUpdate" = false;
        "go.toolsManagement.checkForUpdates" = "off";
      };
    }
  );
}
