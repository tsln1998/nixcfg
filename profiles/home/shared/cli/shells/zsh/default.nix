{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.zsh = {
    enable = true;
    autocd = false;
    defaultKeymap = "emacs";

    envExtra = ''
      if [[ -o interactive ]]; then
        bindkey -e
      fi
    '';

    initContent = ''
      setopt nullglob

      # Ctrl + Left/Right
      bindkey "^[[1;5D" backward-word
      bindkey "^[[1;5C" forward-word

      # Load local profile
      for profile in ~/.config/profile.d/*.sh; do
        test -f "$profile" && source "$profile"
      done
    '';
  };
}
