{
  config,
  tools,
  lib,
  pkgs,
  ...
}:
let
  inherit (config.home) username homeDirectory;
in
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.codex.enable = true;
  programs.codex.package = pkgs.codex;

  home.file = {
    ".codex/auth.json" = {
      text = builtins.toJSON { };
    };
  };

  age.secrets =
    let
      secret = tools.relative "secrets/users/${username}/codex/config.toml.age";
    in
    lib.optionalAttrs (builtins.pathExists secret) {
      "users/${username}/codex/config.toml" = {
        file = secret;
        path = "${homeDirectory}/.codex/config.toml";
        mode = "600";
      };
    };
}
