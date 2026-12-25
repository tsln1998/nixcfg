{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  services.tailscale.ssh.enable = true;
}
