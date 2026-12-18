pkgs:
let
  inherit (pkgs) lib;
  inherit (pkgs.stdenv) hostPlatform;
in
{
  # OpenAI's terminal-based coding agent.
  codex = pkgs.callPackage ./codex { };

  govault = pkgs.callPackage ./govault { };

  openidea = pkgs.callPackage ./openidea { };

  # Managed container image references.
  registry = pkgs.callPackage ./registry { };
}
// lib.optionalAttrs hostPlatform.isLinux {
  # Catppuccin color schemes for Konsole.
  catppuccin-konsole = pkgs.callPackage ./catppuccin/konsole.nix { };
}
// lib.optionalAttrs (hostPlatform.isDarwin || (hostPlatform.isLinux && hostPlatform.isx86_64)) {
  # Another desktop dictionary, but way more faster and definition-rich
  aictionary = pkgs.callPackage ./aictionary { };
}
