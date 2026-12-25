{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/home/nixos"

      "profiles/home/common/cli/replacements/nh"

      "profiles/home/common/cli/shells/atuin"
      "profiles/home/common/cli/shells/bash"
      "profiles/home/common/cli/shells/starship"
      "profiles/home/common/cli/shells/tmux"
      "profiles/home/common/cli/shells/zsh"

      "profiles/home/common/dev/programs/git"
    ]
    ++ tools.scan ./.;

  home.stateVersion = "26.05";
}
