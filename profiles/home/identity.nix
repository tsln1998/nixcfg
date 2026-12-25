{
  config,
  tools,
  lib,
  pkgs,
  ...
}:
let
  inherit (config.home) username homeDirectory;

  publicKeys = (import (tools.relative "secrets/agenix-keys.nix")).users.${username} or [ ];
  authorizedKeys = (import (tools.relative "secrets/authorized-keys.nix")).users.${username} or null;
in
{
  home.packages = [
    pkgs.agenix-cli
  ];

  # Fall back to temporary bootstrap keys if local SSH identities are unavailable.
  age.identityPaths = [
    "${homeDirectory}/.ssh/id_rsa"
    "${homeDirectory}/.ssh/id_ed25519"
    "/tmp/id_rsa"
    "/tmp/id_ed25519"
  ];

  age.secretsDir = "${homeDirectory}/.agenix";
  age.secretsMountPoint = "${homeDirectory}/.agenix.d";

  age.secrets =
    let
      secret = tools.relative "secrets/users/${username}/id_ed25519.age";
    in
    lib.optionalAttrs (builtins.pathExists secret) {
      "users/${username}/id_ed25519" = {
        file = secret;
        path = "${homeDirectory}/.ssh/id_ed25519";
        mode = "600";
        symlink = false;
      };
    };

  home.file = lib.optionalAttrs (publicKeys != [ ]) {
    ".ssh/id_ed25519.pub".text = lib.head publicKeys;
  };

  home.activation = lib.optionalAttrs (authorizedKeys != null) {
    authorizedKeys = lib.hm.dag.entryAfter [ "writeBoundary" ] (
      lib.concatStringsSep "\n" (
        [
          "run mkdir -p -m 700 $HOME/.ssh"
          "run rm -f $HOME/.ssh/authorized_keys"
          "run umask 077"
        ]
        ++ map (key: "run echo ${lib.escapeShellArg key} >> $HOME/.ssh/authorized_keys") authorizedKeys
      )
    );
  };
}
