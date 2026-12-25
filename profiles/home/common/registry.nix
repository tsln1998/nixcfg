{
  config,
  tools,
  lib,
  ...
}:
let
  inherit (config.home) username;

  secret = tools.relative "secrets/users/${username}/nix/nix.conf.age";
in
{
  config = lib.mkIf (builtins.pathExists secret) {
    age.secrets."users/${username}/nix/nix.conf" = {
      file = secret;
      mode = "600";
    };

    nix.extraOptions = ''
      !include ${config.age.secrets."users/${username}/nix/nix.conf".path}
    '';
  };
}
