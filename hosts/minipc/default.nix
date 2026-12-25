{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/os/nixos"

      "profiles/os/common/i18n"

      "profiles/os/nixos/desktop/plasma"
      "profiles/os/nixos/display/sddm"
      "profiles/os/nixos/filesystems/btrfs"
      "profiles/os/nixos/i18n"

      "profiles/os/nixos/kernel/kmscon"
      "profiles/os/nixos/kernel/plymouth"

      "profiles/os/nixos/security/sudo"
      "profiles/os/nixos/services/kpmcore"
      "profiles/os/nixos/services/openssh"
      "profiles/os/nixos/themes/catppuccin"

      "profiles/user/tsln/nixos"
      "profiles/user/tsln/common/home"
    ]
    ++ tools.scan ./.;

  system.stateVersion = "26.05";
}
