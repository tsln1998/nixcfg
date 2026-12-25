{
  config,
  tools,
  lib,
  ...
}:
let
  inherit (config.home) username homeDirectory;

  publicKeys = import (tools.relative "secrets/agenix-keys.nix");
  authorizedKeys = import (tools.relative "secrets/authorized-keys.nix");
in
{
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

  home.file =
    let
      keys = publicKeys.users.${username} or [ ];
    in
    lib.optionalAttrs (keys != [ ]) {
      ".ssh/id_ed25519.pub".text = lib.head keys;
    };

  home.activation = lib.optionalAttrs (authorizedKeys ? users.${username}) {
    authorizedKeys = lib.hm.dag.entryAfter [ "writeBoundary" ] (
      lib.concatStringsSep "\n" (
        [
          "run mkdir -p -m 700 $HOME/.ssh"
          "run rm -f $HOME/.ssh/authorized_keys"
          "run umask 077"
        ]
        ++ map (
          key: "run echo ${lib.escapeShellArg key} >> $HOME/.ssh/authorized_keys"
        ) authorizedKeys.users.${username}
      )
    );
  };
}
