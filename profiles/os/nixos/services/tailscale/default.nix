{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  services.tailscale.enable = true;
  services.tailscale.openFirewall = true;
}
