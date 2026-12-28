{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  services.tailscale.relay.enable = true;
}
