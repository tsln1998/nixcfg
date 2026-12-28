{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/os/nixos/i18n/timezone/HongKong"

      "profiles/os/nixos/kernel/bbr"
      "profiles/os/nixos/networking/firewall"
      "profiles/os/nixos/security/sudo"

      "profiles/os/nixos/services/gitops"
      "profiles/os/nixos/services/openssh"
      "profiles/os/nixos/virtualisation/podman"

      "profiles/user/tsln/nixos/home"
    ]
    ++ tools.scan ./.;

  system.stateVersion = "26.05";
}
