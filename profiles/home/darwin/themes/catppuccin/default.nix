{
  lib,
  tools,
  ...
}:
{
  imports =
    map tools.relative [
      "profiles/home/__base__/themes/catppuccin"
    ]
    ++ tools.parent ./.
    ++ tools.files ./.;

  # Catppuccin
  catppuccin = {
    ghostty.enable = lib.mkDefault true;
    ghostty.flavor = lib.mkDefault "mocha";
  };
}
