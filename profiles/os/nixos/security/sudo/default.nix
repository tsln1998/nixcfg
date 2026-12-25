{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  security.sudo.enable = true;
  security.sudo.wheelNeedsPassword = false;
}
