{
  pkgs,
  # Shared profile helper
  _vsc_profile,
  ...
}:
{
  programs.vscode.profiles.Python = _vsc_profile (
    with pkgs.vscode-extensions;
    {
      extensions = [
        ms-python.python
        ms-python.debugpy
        ms-python.isort
        ms-python.vscode-pylance
        ms-python.autopep8
      ];
    }
  );
}
