{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.jq.enable = true;
}
