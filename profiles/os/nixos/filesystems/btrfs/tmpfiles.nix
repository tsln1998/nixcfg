{ pkgs, ... }:
{
  # Mask tmpfiles.d rules for directories that are btrfs subvolumes here
  environment.etc = {
    "tmpfiles.d/home.conf".source = pkgs.emptyFile;
    "tmpfiles.d/portables.conf".source = pkgs.emptyFile;
    "tmpfiles.d/systemd-nspawn.conf".source = pkgs.emptyFile;
  };
}
