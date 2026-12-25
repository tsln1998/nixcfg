{
  config,
  lib,
  tools,
  ...
}:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.delta = {
    enable = lib.mkDefault true;
    enableGitIntegration = lib.mkDefault config.programs.git.enable;
  };
}
