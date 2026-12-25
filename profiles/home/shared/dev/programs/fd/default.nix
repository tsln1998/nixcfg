{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.fd.enable = true;
}
