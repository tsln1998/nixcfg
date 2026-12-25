{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.htop.enable = true;
}
