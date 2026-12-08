{ config, ... }:
let
  inherit (config.home) homeDirectory;

  SSH_AUTH_SOCK = "${homeDirectory}/.local/share/dev.txchen.govault/ssh-agent.sock";
in
{
  home.sessionVariables = {
    inherit SSH_AUTH_SOCK;
  };

  systemd.user.sessionVariables = {
    inherit SSH_AUTH_SOCK;
  };
}
