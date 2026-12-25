{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/home/nixos/i18n"
    ]
    ++ tools.parent ./.
    ++ tools.files ./.;

  programs.plasma = {
    enable = true;
  };
}
