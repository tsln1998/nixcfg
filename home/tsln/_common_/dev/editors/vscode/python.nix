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
  programs.vscode.profiles.Python = _vsc_profile (
    with pkgs.vscode-extensions;
    {
      extensions = (default.extensions or [ ]) ++ [
        ms-python.python
        ms-python.debugpy
        ms-python.isort
        ms-python.vscode-pylance
        ms-python.autopep8
      ];
    }
  );
}
