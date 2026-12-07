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
  programs.vscode.profiles.Rust = _vsc_profile (
    with pkgs.vscode-extensions;
    {
      extensions = (default.extensions or [ ]) ++ [
        rust-lang.rust-analyzer
        vadimcn.vscode-lldb
      ];
    }
  );
}
