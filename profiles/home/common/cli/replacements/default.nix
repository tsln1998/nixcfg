{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;
}
