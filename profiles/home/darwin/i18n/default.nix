{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/home/__base__/i18n"
    ]
    ++ tools.parent ./.
    ++ tools.files ./.;
}
