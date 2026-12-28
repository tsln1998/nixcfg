{
  pkgs,
  lib,
  tools,
  ...
}:
{
  imports = tools.parent ./. ++ tools.files ./.;

  # Global user configuration
  users.mutableUsers = lib.mkDefault false;
  users.defaultUserShell = lib.mkOverride 999 pkgs.zsh;
}
