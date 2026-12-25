{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/home/darwin"

      "profiles/home/common/cli/monitors/btop"
      "profiles/home/common/cli/monitors/fastfetch"
      "profiles/home/common/cli/monitors/htop"

      "profiles/home/common/cli/replacements/bat"
      "profiles/home/common/cli/replacements/eza"
      "profiles/home/common/cli/replacements/nh"
      "profiles/home/common/cli/replacements/zoxide"

      "profiles/home/common/cli/shells/atuin"
      "profiles/home/common/cli/shells/bash"
      "profiles/home/common/cli/shells/starship"
      "profiles/home/common/cli/shells/tmux"
      "profiles/home/common/cli/shells/zsh"

      "profiles/home/common/dev/agents/herdr"

      "profiles/home/common/dev/editors/zed/profiles/nixd"

      "profiles/home/common/dev/programs/direnv"
      "profiles/home/common/dev/programs/git"

      "profiles/home/darwin/apps/ghostty"
      "profiles/home/darwin/apps/govault/agent"
      "profiles/home/darwin/apps/zed"

      "profiles/home/darwin/i18n/zh-CN"
      "profiles/home/darwin/themes/catppuccin"
    ]
    ++ tools.scan ./.;

  home.stateVersion = "26.05";
}
