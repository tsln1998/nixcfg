{
  config,
  tools,
  lib,
  ...
}:
let
  inherit (tools) relative;
  inherit (config.networking) hostName;

  publicKeys = (import (relative "secrets/agenix-keys.nix")).hosts.${hostName} or [ ];
  authorizedKeys = (import (relative "secrets/authorized-keys.nix")).hosts.${hostName} or null;
in
{
  # Let agenix use system, persisted, or temporary bootstrap keys for decryption.
  age.identityPaths = [
    "/etc/ssh/keys/ssh_host_ed25519_key"
    "/etc/ssh/keys/ssh_host_rsa_key"
  ]
  ++ [
    "/persist/etc/ssh/keys/ssh_host_ed25519_key"
    "/persist/etc/ssh/keys/ssh_host_rsa_key"
  ]
  ++ [
    "/tmp/id_ed25519"
    "/tmp/id_rsa"
  ];

  age.secrets =
    # Private Keys
    let
      file = relative "secrets/hosts/${hostName}/ssh_host_ed25519_key.age";
    in
    lib.optionalAttrs (builtins.pathExists file) {
      "hosts/${hostName}/ssh_host_ed25519_key" = {
        inherit file;

        path = "/etc/ssh/keys/ssh_host_ed25519_key";
        symlink = false;
        mode = "0600";
      };
    };

  environment.etc =
    # Public Keys
    (lib.optionalAttrs (publicKeys != [ ]) {
      "ssh/keys/ssh_host_ed25519_key.pub" = {
        mode = "0644";
        text = lib.head publicKeys;
      };
    })
    # Authorized Keys
    // (lib.optionalAttrs (authorizedKeys != null) {
      "ssh/keys/authorized_keys" = {
        mode = "0644";
        text = lib.concatStringsSep "\n" authorizedKeys;
      };
    });
}
