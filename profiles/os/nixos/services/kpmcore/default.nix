{ pkgs, tools, ... }:
let
  inherit (pkgs.kdePackages) kpmcore;
in
{
  imports = tools.parent ./. ++ tools.files ./.;

  # Partition Manager runs in the user session, but its helper needs system D-Bus and Polkit.
  services.dbus.packages = [ kpmcore ];

  # Expose the helper's action definitions to Polkit through the system profile.
  environment.systemPackages = [ kpmcore ];
}
