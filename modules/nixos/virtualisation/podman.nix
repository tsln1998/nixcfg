{ lib, config, ... }:
let
  inherit (config.virtualisation.podman) enable;
in
{
  virtualisation.podman.autoPrune.enable = lib.mkDefault enable;
  virtualisation.podman.autoPrune.dates = lib.mkDefault "weekly";
  virtualisation.podman.autoPrune.flags = lib.mkDefault [
    "--all"
    "--volumes"
  ];
}
