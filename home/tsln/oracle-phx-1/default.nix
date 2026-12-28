{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/home/nixos"

      "profiles/home/shared/cli/replacements/nh"

      "profiles/home/shared/cli/shells/atuin"
      "profiles/home/shared/cli/shells/starship"
      "profiles/home/shared/cli/shells/tmux"
      "profiles/home/shared/cli/shells/zsh"

      "profiles/home/shared/dev/programs/git"
    ]
    ++ tools.scan ./.;

  home.stateVersion = "26.05";
}
