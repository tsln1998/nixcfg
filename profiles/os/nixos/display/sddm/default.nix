{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  services.displayManager.sddm = {
    enable = true;
    enableHidpi = true;
    wayland.enable = true;
    autoNumlock = true;
  };
}
