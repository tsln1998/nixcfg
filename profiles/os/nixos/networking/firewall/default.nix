{ lib, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  networking = {
    firewall.enable = true;
    nftables.enable = lib.mkDefault true;
  };
}
