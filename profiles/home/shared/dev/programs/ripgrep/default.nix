{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.ripgrep.enable = true;
}
