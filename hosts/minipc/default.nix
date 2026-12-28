{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/os/nixos/desktop/plasma"
      "profiles/os/nixos/display/sddm"
      "profiles/os/nixos/filesystems/btrfs"
      "profiles/os/nixos/i18n/timezone/HongKong"
      "profiles/os/nixos/i18n/zh_CN"
      "profiles/os/nixos/kernel/kmscon"
      "profiles/os/nixos/kernel/plymouth"
      "profiles/os/nixos/networking/firewall"
      "profiles/os/nixos/networking/networkmanager"
      "profiles/os/nixos/security/sudo"
      "profiles/os/nixos/services/kpmcore"
      "profiles/os/nixos/services/openssh"
      "profiles/os/nixos/services/tailscale/exit"
      "profiles/os/nixos/services/tailscale/ssh"
      "profiles/os/nixos/themes/catppuccin"
      "profiles/os/nixos/virtualisation/docker"

      "profiles/user/tsln/nixos/home"
    ]
    ++ tools.scan ./.;

  system.stateVersion = "26.05";
}
