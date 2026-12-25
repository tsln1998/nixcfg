{
  pkgs,
  lib,
  config,
  tools,
  ...
}:
let
  inherit (pkgs.stdenv.hostPlatform) isLinux;
  inherit (config.fonts.fontconfig) defaultFonts;

  fonts = {
    primary = lib.head defaultFonts.monospace;
    fallbacks = map (lib.strings.replaceString "CJK" "Mono CJK") (
      defaultFonts.sansSerif ++ defaultFonts.emoji
    );
  };

  catppuccin = builtins.fromJSON (
    builtins.readFile (
      builtins.fetchurl {
        url = "https://raw.githubusercontent.com/catppuccin/zed/4314cb05c74d141b7962290a41d6087e8c0ad02f/themes/catppuccin-mauve.json";
        sha256 = "sha256-uPE9yx6RT1WWZszww5+iLZ0IrruEYddfiOBaA7uewbE=";
      }
    )
  );

  theme = lib.findFirst (
    theme: theme.name == "Catppuccin Mocha"
  ) (throw "Catppuccin Mocha is missing from the pinned Zed theme file") catppuccin.themes;
in
{
  imports =
    map tools.relative [
      "profiles/home/__base__/i18n"
    ]
    ++ tools.parent ./.
    ++ tools.files ./.;

  programs.zed-editor = {
    # Keep user config under Nix control
    mutableUserDebug = false;
    mutableUserKeymaps = false;
    mutableUserSettings = false;
    mutableUserTasks = false;

    # Extensions
    extensions = [
      "material-icon-theme"
      # Common
      "dockerfile"
      "toml"
      "log"
      "sql"
    ];

    # Install the remote server on Linux
    installRemoteServer = isLinux;

    # User settings
    userSettings = {
      # Disable AI features
      disable_ai = true;

      # Use JetBrains keybindings
      base_keymap = "JetBrains";

      # Themes
      icon_theme = "Material Icon Theme";

      theme = {
        light = "One Light";
        dark = "One Dark";
      };

      # Reveal open files in their existing pane
      reveal_if_open = true;

      # Open new windows with an empty tab
      default_open_behavior = "new_window";

      # Hide the sign-in button
      title_bar = {
        show_sign_in = false;
      };

      # Highlight the focused pane
      active_pane_modifiers = {
        border_size = 1.0;
      };

      # Tab bar
      tabs = {
        file_icons = true;
        git_status = true;
        show_diagnostics = "errors";
      };

      # UI fonts
      ui_font_family = fonts.primary;
      ui_font_fallbacks = fonts.fallbacks;

      buffer_font_family = fonts.primary;
      buffer_font_fallbacks = fonts.fallbacks;
      buffer_font_size = 14.0;
      buffer_line_height = {
        custom = 1.4;
      };

      # Minimap
      minimap = {
        show = "auto";
      };

      # Diff
      diff_view_style = "unified";

      # Terminal
      terminal = {
        font_family = fonts.primary;
        font_fallbacks = fonts.fallbacks;
        show_count_badge = true;
      };

      theme_overrides = {
        "One Light" = lib.filterAttrs (name: _: lib.hasPrefix "terminal." name) theme.style;
      };

      # Panels
      git_panel = {
        dock = "left";
        group_by = "staging";
        folder_indicator = "both";
        entry_primary_click_action = "project_diff";
        file_icons = true;
        tree_view = true;
        show_count_badge = true;
        default_width = 400;
      };

      project_panel = {
        dock = "left";
        folder_indicator = "both";
        git_status_indicator = true;
        hide_root = true;
        indent_size = 12.0;
        default_width = 400;
      };

      collaboration_panel = {
        button = false;
      };

      # Markdown
      markdown_preview = {
        max_width = 1400;
      };

      # Trust all Git worktrees
      session = {
        trust_all_worktrees = true;
      };

      # Disable auto updates
      auto_update = false;

      # Disable extension suggestions
      suggest_extensions = false;

      # Disable telemetry and data retention
      telemetry = {
        diagnostics = false;
        metrics = false;
        anthropic_retention = false;
      };
    };

    # User keymaps
    userKeymaps = [
      # Toggle workspace zoom (full screen)
      {
        context = "Workspace";
        bindings = {
          "f12" = "workspace::ToggleZoom";
        };
      }
      {
        context = "Editor";
        unbind = {
          "f12" = "editor::GoToDefinition";
        };
      }
      # Toggle diff viewer
      {
        context = "Editor && multibuffer";
        bindings = {
          "f4" = "editor::OpenExcerpts";
        };
      }
      {
        context = "Editor && !multibuffer";
        bindings = {
          "f4" = "git::OpenFileDiff";
        };
      }
      {
        unbind = {
          "f4" = "debugger::Start";
        };
      }
      # Toggle Repository
      {
        bindings = {
          "ctrl-escape" = "git::SelectRepo";
        };
      }
      # Unbind conflicted
      {
        context = "Workspace";
        unbind = {
          "ctrl-j" = "workspace::ToggleBottomDock";
        };
      }
      {
        context = "Workspace";
        unbind = {
          "shift shift" = "command_palette::Toggle";
        };
      }
    ];
  };
}
