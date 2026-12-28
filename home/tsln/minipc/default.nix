{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/home/nixos"

      "profiles/home/shared/cli/editors/neovim"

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
      "profiles/home/shared/dev/agents/openai"
      "profiles/home/shared/dev/agents/skills/workflow-commit"

      "profiles/home/shared/dev/editors/zed/profiles/nixd"
      "profiles/home/shared/dev/editors/zed/profiles/proto"

      "profiles/home/shared/dev/languages/gcc"
      "profiles/home/shared/dev/languages/go"
      "profiles/home/shared/dev/languages/nodejs"
      "profiles/home/shared/dev/languages/python"
      "profiles/home/shared/dev/languages/rust"

      "profiles/home/shared/dev/libraries/openssl"

      "profiles/home/shared/dev/programs/beads"
      "profiles/home/shared/dev/programs/cloc"
      "profiles/home/shared/dev/programs/codegraph"
      "profiles/home/shared/dev/programs/delta"
      "profiles/home/shared/dev/programs/direnv"
      "profiles/home/shared/dev/programs/fd"
      "profiles/home/shared/dev/programs/git"
      "profiles/home/shared/dev/programs/jq"
      "profiles/home/shared/dev/programs/mcporter"
      "profiles/home/shared/dev/programs/openspec"
      "profiles/home/shared/dev/programs/ripgrep"
      "profiles/home/shared/dev/programs/skills"

      "profiles/home/shared/ops/fluxcd"
      "profiles/home/shared/ops/kubectl"

      "profiles/home/nixos/apps/alacritty"
      "profiles/home/nixos/apps/beekeeper"
      "profiles/home/nixos/apps/bruno"
      "profiles/home/nixos/apps/chromium"
      "profiles/home/nixos/apps/dbx"
      "profiles/home/nixos/apps/feishu"
      "profiles/home/nixos/apps/filelight"
      "profiles/home/nixos/apps/gitcomet"
      "profiles/home/nixos/apps/govault/agent"
      "profiles/home/nixos/apps/headlamp"
      "profiles/home/nixos/apps/isoimagewriter"
      "profiles/home/nixos/apps/kalk"
      "profiles/home/nixos/apps/koko"
      "profiles/home/nixos/apps/konsole"
      "profiles/home/nixos/apps/libreoffice"
      "profiles/home/nixos/apps/openidea"
      "profiles/home/nixos/apps/partitionmanager"
      "profiles/home/nixos/apps/skanlite"
      "profiles/home/nixos/apps/vlc"
      "profiles/home/nixos/apps/zed"

      "profiles/home/nixos/desktop/plasma/alaways-on"
      "profiles/home/nixos/i18n/zh-CN"
      "profiles/home/nixos/themes/catppuccin"
    ]
    ++ tools.scan ./.;

  home.stateVersion = "26.05";
}
