{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.bash = {
    enable = true;

    initExtra = ''
      # Load local profile
      for profile in ~/.config/profile.d/*.sh; do
        test -f "$profile" && source "$profile"
      done
    '';
  };
}
