{
  pkgs,
  # Shared profile helper
  _vsc_profile,
  ...
}:
{
  programs.vscode.profiles.Go = _vsc_profile (
    with pkgs.vscode-extensions;
    {
      extensions = [
        golang.go
        bufbuild.vscode-buf
        openfga.openfga-vscode
      ];
      userSettings = {
        "go.showWelcome" = false;
        "go.diagnostic.vulncheck" = "Off";
        "go.toolsManagement.autoUpdate" = false;
        "go.toolsManagement.checkForUpdates" = "off";
      };
    }
  );
}
