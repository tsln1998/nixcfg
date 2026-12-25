{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/home/nixos"

      "profiles/home/common/cli/editors/neovim"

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
      "profiles/home/common/dev/agents/openai"
      "profiles/home/common/dev/agents/skills/workflow-commit"

      "profiles/home/common/dev/editors/zed/profiles/nixd"
      "profiles/home/common/dev/editors/zed/profiles/proto"

      "profiles/home/common/dev/languages/gcc"
      "profiles/home/common/dev/languages/go"
      "profiles/home/common/dev/languages/nodejs"
      "profiles/home/common/dev/languages/python"
      "profiles/home/common/dev/languages/rust"

      "profiles/home/common/dev/libraries/openssl"

      "profiles/home/common/dev/programs/beads"
      "profiles/home/common/dev/programs/cloc"
      "profiles/home/common/dev/programs/codegraph"
      "profiles/home/common/dev/programs/delta"
      "profiles/home/common/dev/programs/direnv"
      "profiles/home/common/dev/programs/fd"
      "profiles/home/common/dev/programs/git"
      "profiles/home/common/dev/programs/jq"
      "profiles/home/common/dev/programs/mcporter"
      "profiles/home/common/dev/programs/openspec"
      "profiles/home/common/dev/programs/ripgrep"
      "profiles/home/common/dev/programs/skills"

      "profiles/home/common/ops/fluxcd"
      "profiles/home/common/ops/kubectl"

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
