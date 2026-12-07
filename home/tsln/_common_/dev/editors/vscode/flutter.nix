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
  programs.vscode.profiles.Flutter = _vsc_profile (
    with pkgs.vscode-extensions;
    {
      extensions = (default.extensions or [ ]) ++ [
        dart-code.dart-code
        dart-code.flutter
      ];
    }
  );
}
