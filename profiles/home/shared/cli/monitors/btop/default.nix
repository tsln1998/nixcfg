{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.btop = {
    enable = true;
    settings = {
      theme_background = false;
    };
  };
}
