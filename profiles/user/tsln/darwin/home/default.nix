{
  inputs,
  config,
  lib,
  tools,
  ...
}:
{
  imports = [
    inputs.home-manager.darwinModules.home-manager
  ]
  ++ tools.parent ./.
  ++ tools.files ./.;

  home-manager.users.tsln = tools.relative "home/tsln/${lib.toLower config.networking.hostName}";
}
