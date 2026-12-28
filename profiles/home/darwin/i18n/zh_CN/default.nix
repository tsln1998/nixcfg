{ tools, lib, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  # Use Simplified Chinese as the default locale.
  home.language.base = lib.mkDefault "zh_CN.UTF-8";
}
