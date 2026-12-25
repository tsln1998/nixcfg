{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  # Leave the flake registry and NIX_PATH independent of the system's nixpkgs input.
  nixpkgs.flake.setFlakeRegistry = false;
  nixpkgs.flake.setNixPath = false;
}
