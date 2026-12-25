{ config, lib, ... }:
let
  inherit (config.home) homeDirectory;
in
{
  age.identityPaths = lib.mkBefore [
    "/persist${homeDirectory}/.ssh/id_rsa"
    "/persist${homeDirectory}/.ssh/id_ed25519"
  ];
}
