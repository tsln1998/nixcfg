{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/home/darwin"

      "profiles/home/shared/cli/monitors/btop"
      "profiles/home/shared/cli/monitors/fastfetch"
      "profiles/home/shared/cli/monitors/htop"

      "profiles/home/shared/cli/replacements/bat"
      "profiles/home/shared/cli/replacements/eza"
      "profiles/home/shared/cli/replacements/nh"
      "profiles/home/shared/cli/replacements/zoxide"

      "profiles/home/shared/cli/shells/atuin"
      "profiles/home/shared/cli/shells/starship"
      "profiles/home/shared/cli/shells/tmux"
      "profiles/home/shared/cli/shells/zsh"

      "profiles/home/shared/dev/agents/herdr"

      "profiles/home/shared/dev/editors/zed/profiles/nixd"

      "profiles/home/shared/dev/programs/direnv"
      "profiles/home/shared/dev/programs/git"

      "profiles/home/darwin/apps/ghostty"
      "profiles/home/darwin/apps/govault/agent"
      "profiles/home/darwin/apps/zed"

      "profiles/home/darwin/i18n/zh-CN"
      "profiles/home/darwin/themes/catppuccin"
    ]
    ++ tools.scan ./.;

  home.stateVersion = "26.05";
}
