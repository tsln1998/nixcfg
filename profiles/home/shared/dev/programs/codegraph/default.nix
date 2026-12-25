{ pkgs, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  home.packages = [
    pkgs.codegraph
  ];

  programs.git = {
    ignores = [
      ".codegraph"
    ];
  };
}
