{
  lib,
  tools,
  ...
}:
{
  imports = tools.parent ./. ++ tools.files ./.;

  users.users.tsln.home = "/Users/tsln";
  system.primaryUser = lib.mkForce "tsln";
}
