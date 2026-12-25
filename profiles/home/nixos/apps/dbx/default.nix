{ pkgs, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  home.packages = with pkgs; [
    dbx
  ];
}
