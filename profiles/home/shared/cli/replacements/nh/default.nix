{
  pkgs,
  tools,
  config,
  ...
}:
let
  inherit (pkgs.stdenv.hostPlatform) isLinux;
  inherit (config.home) homeDirectory;
in
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.nh = {
    enable = true;
    flake = if isLinux then "/etc/nixos" else "${homeDirectory}/Nix";
  };
}
