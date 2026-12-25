{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/os/nixos"

      "profiles/os/common/i18n/timezone"

      "profiles/os/nixos/kernel/bbr"
      "profiles/os/nixos/security/sudo"

      "profiles/os/nixos/services/gitops"
      "profiles/os/nixos/services/openssh"
      "profiles/os/nixos/virtualisation/podman"

      "profiles/user/tsln/nixos"
      "profiles/user/tsln/common/home"
    ]
    ++ tools.scan ./.;

  system.stateVersion = "26.05";
}
