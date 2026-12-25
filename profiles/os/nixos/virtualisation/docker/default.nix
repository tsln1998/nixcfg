{
  lib,
  config,
  tools,
  ...
}:
let
  inherit (config.virtualisation.docker) enable;
in
{
  imports = tools.parent ./. ++ tools.files ./.;

  virtualisation.oci-containers.backend = lib.mkOptionDefault "docker";

  virtualisation.docker.enable = true;
  virtualisation.docker.enableOnBoot = true;

  virtualisation.docker.autoPrune.enable = lib.mkDefault enable;
  virtualisation.docker.autoPrune.dates = lib.mkDefault "weekly";
  virtualisation.docker.autoPrune.flags = lib.mkDefault [
    "--all"
    "--volumes"
  ];
}
