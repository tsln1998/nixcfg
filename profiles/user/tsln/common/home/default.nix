{
  config,
  lib,
  tools,
  ...
}:
let
  inherit (config.networking) hostName;
in
{
  imports = tools.parent ./. ++ tools.files ./.;

  home-manager.users.tsln = tools.relative "home/tsln/${lib.toLower hostName}";
}
