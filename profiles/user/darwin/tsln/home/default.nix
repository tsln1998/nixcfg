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
  ++ map tools.relative [
    "profiles/user/__base__/home"
  ]
  ++ tools.parent ./.
  ++ tools.files ./.;

  home-manager.users.tsln = tools.relative "home/tsln/${lib.toLower config.networking.hostName}";
}
