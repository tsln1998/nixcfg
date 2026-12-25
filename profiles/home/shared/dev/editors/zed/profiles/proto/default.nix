{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.zed-editor = {
    extensions = [ "proto" ];
  };
}
