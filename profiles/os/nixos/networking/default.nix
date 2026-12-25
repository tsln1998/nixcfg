{ lib, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  networking.usePredictableInterfaceNames = lib.mkDefault false;
}
