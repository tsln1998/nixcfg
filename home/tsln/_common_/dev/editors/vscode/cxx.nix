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
  programs.vscode.profiles.Cxx = _vsc_profile (
    with pkgs.vscode-extensions;
    {
      extensions = (default.extensions or [ ]) ++ [
        ms-vscode.cpptools
        ms-vscode.cmake-tools
        vadimcn.vscode-lldb
      ];
    }
  );
}
