{ config, ... }:
{
  networking.firewall.trustedInterfaces = [
    config.services.tailscale.interfaceName
  ];
}
