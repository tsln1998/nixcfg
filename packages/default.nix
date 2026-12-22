pkgs:
let
  inherit (pkgs) lib;
  inherit (pkgs.stdenv) hostPlatform;
in
{
  # OpenAI's terminal-based coding agent.
  codex = pkgs.callPackage ./codex { };

  # Managed container image references.
  registry = pkgs.callPackage ./registry { };
}
// lib.optionalAttrs hostPlatform.isLinux {
  # Desktop client for SQL and NoSQL databases.
  dbx = pkgs.callPackage ./dbx { };

  # Desktop client for Vaultwarden and Bitwarden-compatible servers.
  govault = pkgs.callPackage ./govault { };

  # Open-source IDE inspired by IntelliJ IDEA.
  openidea = pkgs.callPackage ./openidea { };

  # Catppuccin color schemes for Konsole.
  catppuccin-konsole = pkgs.callPackage ./catppuccin/konsole.nix { };
}
