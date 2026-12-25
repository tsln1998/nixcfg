{
  inputs,
  outputs,
  config,
  tools,
  lib,
  pkgs,
  ...
}:
let
  inherit (pkgs.stdenv.hostPlatform) isLinux;

  directory = if isLinux then "/home/${config.home.username}" else "/Users/${config.home.username}";
in
{
  imports = [
    inputs.agenix.homeManagerModules.default
    inputs.catppuccin.homeModules.catppuccin
    outputs.homeModules.default
  ]
  ++ tools.parent ./.
  ++ tools.files ./.;

  home = {
    username = lib.mkDefault "tsln";
    homeDirectory = lib.mkDefault directory;
  };
}
