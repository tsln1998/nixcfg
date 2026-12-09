{ pkgs, ... }:
with pkgs;
with kdePackages;
{
  services.desktopManager.plasma6 = {
    enable = true;
    notoPackage = pkgs.emptyDirectory;
  };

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

  environment.systemPackages = [
    kalk
    koko
    partitionmanager
  ];
}
