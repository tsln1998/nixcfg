{
  inputs,
  config,
  tools,
  lib,
  ...
}:
{
  imports = [
    inputs.plasma-manager.homeModules.plasma-manager
  ]
  ++ tools.parent ./.
  ++ tools.files ./.;

  # Try persisted SSH identities first when decrypting secrets.
  age.identityPaths = lib.mkBefore [
    "/persist${config.home.homeDirectory}/.ssh/id_rsa"
    "/persist${config.home.homeDirectory}/.ssh/id_ed25519"
  ];
}
