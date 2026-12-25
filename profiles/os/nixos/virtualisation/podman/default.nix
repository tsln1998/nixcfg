{
  lib,
  config,
  tools,
  ...
}:
let
  inherit (config.virtualisation.podman) enable;
in
{
  imports = tools.parent ./. ++ tools.files ./.;

  virtualisation.oci-containers.backend = lib.mkDefault "podman";

  virtualisation.podman.enable = true;

  virtualisation.podman.autoPrune.enable = lib.mkDefault enable;
  virtualisation.podman.autoPrune.dates = lib.mkDefault "weekly";
  virtualisation.podman.autoPrune.flags = lib.mkDefault [
    "--all"
    "--volumes"
  ];
}
