{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  services.warp = {
    enable = true;
    port = 2080;
  };
}
