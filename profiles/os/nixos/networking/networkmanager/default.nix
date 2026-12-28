{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  networking.networkmanager.enable = true;
}
