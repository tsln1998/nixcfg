{ pkgs, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  # Partition Manager runs in the user session, but its helper needs system D-Bus and Polkit.
  services.dbus.packages = [ pkgs.kdePackages.kpmcore ];
  environment.systemPackages = [ pkgs.kdePackages.kpmcore ];
}
