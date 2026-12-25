{
  lib,
  pkgs,
  config,
  tools,
  ...
}:
let
  inherit (config.home) username homeDirectory;
in
{
  imports = tools.parent ./. ++ tools.files ./.;

  home.packages = [
    pkgs.kubectl
  ];

  age.secrets =
    let
      secret = tools.relative "secrets/users/${username}/kube/config.age";
    in
    lib.optionalAttrs (builtins.pathExists secret) {
      "users/${username}/kube/config" = {
        file = secret;
        path = "${homeDirectory}/.kube/config";
        mode = "644";
      };
    };
}
