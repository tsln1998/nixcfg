{
  lib,
  tools,
  ...
}:
{
  imports = tools.parent ./. ++ tools.files ./.;

  # Apply user-specific macOS settings to tsln by default.
  system.primaryUser = lib.mkDefault "tsln";

  # Use the existing macOS home directory for the tsln account.
  users.users.tsln.home = lib.mkDefault "/Users/tsln";
}
