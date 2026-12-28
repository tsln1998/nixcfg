{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };
}
