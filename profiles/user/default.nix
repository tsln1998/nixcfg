{ lib, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  # Enable zsh programs
  programs.zsh.enable = lib.mkDefault true;
}
