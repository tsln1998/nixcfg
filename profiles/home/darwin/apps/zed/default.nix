{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.zed-editor = {
    enable = true;
    package = null;
  };
}
