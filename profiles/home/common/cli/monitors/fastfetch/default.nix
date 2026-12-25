{ pkgs, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.fastfetch.enable = true;
  programs.fastfetch.package = pkgs.fastfetch-unwrapped;
}
