{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.direnv = {
    enable = true;
    nix-direnv = {
      enable = true;
    };
  };
}
