{ pkgs, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  home.packages = [
    pkgs.kdePackages.partitionmanager
  ];
}
