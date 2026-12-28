{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  services.tailscale.exit.enable = true;
}
