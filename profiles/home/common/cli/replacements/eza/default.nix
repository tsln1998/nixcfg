{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.eza = {
    enable = true;
  };
}
