{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = true;
  };
}
