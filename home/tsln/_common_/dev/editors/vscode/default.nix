{
  pkgs,
  lib,
  tools,
  config,
  ...
}:
let
  inherit (config.fonts.fontconfig) defaultFonts;

  _vsc_profile =
    profile:
    profile
    // {
      # Merge profile extensions with shared ones
      extensions =
        (profile.extensions or [ ])
        ++ (with pkgs.vscode-extensions; [
          # Keybindings
          k--kato.intellij-idea-keybindings
          # Themes
          github.github-vscode-theme
          pkief.material-icon-theme
          miguelsolorio.fluent-icons
          # Rainbow
          oderwat.indent-rainbow
          # Git
          codezombiech.gitignore
          waderyan.gitblame
          # Nix
          jnoortheen.nix-ide
          # Direnv
          mkhl.direnv
          # Remote
          ms-vscode-remote.remote-ssh
          # Common
          editorconfig.editorconfig
          gruntfuggly.todo-tree
          tamasfe.even-better-toml
          redhat.vscode-yaml
          usernamehw.errorlens
        ]);

      # Merge profile settings with shared ones
      userSettings = (profile.userSettings or { }) // {
        # Disable AI features
        "chat.disableAIFeatures" = lib.mkDefault true;

        # Window behavior and appearance
        "window.commandCenter" = lib.mkDefault false;
        "window.autoDetectColorScheme" = lib.mkDefault true;
        "window.openFilesInNewWindow" = lib.mkDefault "off";
        "window.openFoldersInNewWindow" = lib.mkDefault "on";
        "window.title" = lib.mkDefault "\${rootName}\${separator}\${appName}";

        # Workbench behavior and themes
        "workbench.startupEditor" = lib.mkDefault "none";
        "workbench.tips.enabled" = false;
        "workbench.editor.useModal" = lib.mkDefault "off";
        "workbench.settings.editor" = lib.mkDefault "json";
        "workbench.iconTheme" = lib.mkDefault "material-icon-theme";
        "workbench.productIconTheme" = lib.mkDefault "fluent-icons";
        "workbench.preferredLightColorTheme" = lib.mkDefault "GitHub Light";
        "workbench.preferredDarkColorTheme" = lib.mkDefault "GitHub Dark";
        "workbench.preferredHighContrastLightColorTheme" = "GitHub Light High Contrast";
        "workbench.preferredHighContrastColorTheme" = "GitHub Dark High Contrast";
        "workbench.experimental.modernUI" = lib.mkDefault false;

        # File handling
        "files.autoSaveWhenNoErrors" = lib.mkDefault true;
        "files.autoSaveWorkspaceFilesOnly" = lib.mkDefault true;
        "files.eol" = lib.mkDefault "\n";
        "files.enableTrash" = lib.mkDefault false;

        # Editor fonts
        "editor.fontLigatures" = lib.mkDefault true;
        "editor.fontFamily" = lib.mkDefault (
          lib.strings.concatStringsSep ", " (
            map (font: "'${font}'") (
              defaultFonts.monospace ++ defaultFonts.sansSerif ++ defaultFonts.serif ++ defaultFonts.emoji
            )
          )
        );

        # Editor behavior
        "editor.cursorSmoothCaretAnimation" = lib.mkDefault "on";
        "editor.cursorBlinking" = lib.mkDefault "phase";
        "editor.inlineSuggest.enabled" = lib.mkDefault true;
        "editor.acceptSuggestionOnCommitCharacter" = lib.mkDefault false;
        "editor.guides.bracketPairs" = lib.mkDefault true;
        "editor.formatOnSave" = lib.mkDefault false;
        "editor.largeFileOptimizations" = lib.mkDefault false;
        "editor.inlineSuggest.showToolbar" = lib.mkDefault "always";
        "editor.minimap.autohide" = lib.mkDefault "scroll";

        # Terminal
        "terminal.integrated.cursorStyle" = lib.mkDefault "line";
        "terminal.integrated.cursorStyleInactive" = lib.mkDefault "underline";

        # Explorer
        "explorer.autoReveal" = lib.mkDefault true;
        "explorer.autoRevealExclude" = lib.mkDefault {
          "**/node_modules" = lib.mkDefault true;
        };

        # Git
        "git.autofetch" = lib.mkDefault true;
        "git.fetchOnPull" = lib.mkDefault true;
        "git.enableSmartCommit" = lib.mkDefault true;
        "git.detectSubmodules" = lib.mkDefault false;

        # Source control
        "scm.defaultViewMode" = lib.mkDefault "tree";
        "scm.repositories.explorer" = lib.mkDefault true;
        "scm.repositories.selectionMode" = lib.mkDefault "single";

        # Git blame
        "gitblame.delayBlame" = lib.mkDefault 500;
        "gitblame.ignoreWhitespace" = lib.mkDefault true;

        # Nix integration
        "nix.enableLanguageServer" = lib.mkDefault true;
        "nix.serverPath" = lib.mkDefault "nixd";
        "nix.formatterPath" = lib.mkDefault "nixfmt";

        # Workspace trust
        "security.workspace.trust.enabled" = lib.mkDefault false;

        # Updates
        "update.showReleaseNotes" = lib.mkDefault false;
        "update.titleBar" = lib.mkDefault false;

        # Telemetry
        "redhat.telemetry.enabled" = lib.mkDefault false;
      };

      # Merge profile keybindings with shared ones
      keybindings = (profile.keybindings or [ ]) ++ [
        # Remove default Ctrl+P quick open
        {
          key = "ctrl+p";
          command = "-workbench.action.quickOpen";
        }
        # Remove Ctrl+P parameter hints
        {
          key = "ctrl+p";
          command = "-editor.action.triggerParameterHints";
          when = "editorHasSignatureHelpProvider && editorTextFocus";
        }
        # Remove Ctrl+P file picker navigation
        {
          key = "ctrl+p";
          command = "-workbench.action.quickOpenNavigateNextInFilePicker";
          when = "inFilesPicker && inQuickOpen";
        }
        # Remove F1 hover
        {
          key = "f1";
          command = "-editor.action.showHover";
          when = "editorTextFocus";
        }
      ];
    };
in
{
  imports = tools.scan ./.;

  # Expose the profile helper to submodules
  _module.args = {
    inherit _vsc_profile;
  };

  # Keep extensions under Nix control
  programs.vscode.mutableExtensionsDir = false;

  # Default profile
  programs.vscode.profiles.default = _vsc_profile {
    # Disable update checks
    enableUpdateCheck = false;
    # Disable extension update checks
    enableExtensionUpdateCheck = false;
  };
}
