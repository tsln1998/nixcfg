{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/os/nixos/i18n/timezone/HongKong"
      "profiles/os/nixos/kernel/bbr"
      "profiles/os/nixos/networking/firewall"
      "profiles/os/nixos/security/sudo"
      "profiles/os/nixos/services/gitops"
      "profiles/os/nixos/services/hysteria"
      "profiles/os/nixos/services/magpie"
      "profiles/os/nixos/services/nginx"
      "profiles/os/nixos/services/openssh"
      "profiles/os/nixos/services/substore"
      "profiles/os/nixos/services/tailscale/exit"
      "profiles/os/nixos/services/tailscale/relay"
      "profiles/os/nixos/services/tailscale/ssh"
      "profiles/os/nixos/services/warp"
      "profiles/os/nixos/services/xray"
      "profiles/os/nixos/virtualisation/podman"

      "profiles/user/nixos/tsln/home"
    ]
    ++ tools.scan ./.;

  system.stateVersion = "26.05";
}
