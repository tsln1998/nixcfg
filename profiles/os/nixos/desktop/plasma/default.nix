{
  lib,
  pkgs,
  tools,
  ...
}:
with pkgs;
with kdePackages;
{
  imports = tools.parent ./. ++ tools.files ./.;

  services.desktopManager.plasma6 = {
    enable = true;
    notoPackage = pkgs.emptyDirectory;
  };

  # The NixOS Plasma 6 module enables KDE PIM with mkDefault true.
  # Disable it by default to omit KMail, Kontact, and Merkuro while allowing
  # hosts to opt in explicitly.
  programs.kde-pim.enable = lib.mkOverride 999 false;

  systemd.user.services = {
    kde-baloo = {
      enable = false;
    };
    kde-baloo-idle-monitor = {
      enable = false;
    };
    plasma-baloorunner = {
      enable = false;
    };
  };

  environment.plasma6.excludePackages = [
    qrca
    elisa
    discover
    khelpcenter
    plasma-browser-integration
    plasma-workspace-wallpapers
  ];
}
