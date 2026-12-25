{ pkgs, ... }:
{
  # Global user configuration
  users.mutableUsers = false;
  users.defaultUserShell = pkgs.zsh;

  programs.zsh.enable = true;
}
