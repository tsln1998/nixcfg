{ tools, config, ... }:
let
  inherit (tools) relative;
  inherit (config.home) username;
in
{
  # Secrets
  age.secrets."users/${username}/nix/nix.conf" = {
    file = relative "secrets/users/${username}/nix/nix.conf.age";
    mode = "600";
  };

  # Install access-tokens to ~/.config/nix/nix.conf
  nix.extraOptions = ''
    !include ${config.age.secrets."users/${username}/nix/nix.conf".path}
  '';
}
