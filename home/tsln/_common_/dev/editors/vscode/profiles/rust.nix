{
  pkgs,
  # Shared profile helper
  _vsc_profile,
  ...
}:
{
  programs.vscode.profiles.Rust = _vsc_profile (
    with pkgs.vscode-extensions;
    {
      extensions = [
        rust-lang.rust-analyzer
        vadimcn.vscode-lldb
      ];
    }
  );
}
