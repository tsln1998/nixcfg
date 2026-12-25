{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/home/common/i18n"
    ]
    ++ tools.parent ./.
    ++ tools.files ./.;
}
