{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.bat = {
    enable = true;
  };

  home.shellAliases.cat = "bat -p";
}
