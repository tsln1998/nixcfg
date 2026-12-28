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

  # Derive the platform-specific home directory from the effective username.
  home.username = lib.mkDefault "tsln";
  home.homeDirectory = lib.mkDefault directory;

  # Schedule daily garbage collection with a randomized delay.
  nix.gc.dates = lib.mkDefault "daily";
  nix.gc.persistent = lib.mkDefault true;
  nix.gc.randomizedDelaySec = lib.mkDefault "15min";
}
