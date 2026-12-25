{ inputs, tools, ... }:
{
  imports = [
    inputs.plasma-manager.homeModules.plasma-manager
  ]
  ++ tools.parent ./.
  ++ tools.files ./.;
}
