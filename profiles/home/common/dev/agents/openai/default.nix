{
  config,
  tools,
  pkgs,
  ...
}:
let
  inherit (tools) relative;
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

  age.secrets."users/${username}/codex/config.toml" = {
    file = relative "secrets/users/${username}/codex/config.toml.age";
    path = "${homeDirectory}/.codex/config.toml";
    mode = "600";
  };
}
