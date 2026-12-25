{
  inputs,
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

  users.users.tsln.home = "/Users/tsln";
  system.primaryUser = lib.mkForce "tsln";
}
