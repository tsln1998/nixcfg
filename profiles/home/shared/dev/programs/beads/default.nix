{ pkgs, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  home.packages = [
    pkgs.beads
  ];

  programs.git = {
    ignores = [ ".beads" ];
  };
}
