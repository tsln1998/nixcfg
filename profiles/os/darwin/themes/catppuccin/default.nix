{ tools, ... }:
{
  imports =
    map tools.relative [ "profiles/os/__base__/themes/catppuccin" ]
    ++ tools.parent ./.
    ++ tools.files ./.;
}
