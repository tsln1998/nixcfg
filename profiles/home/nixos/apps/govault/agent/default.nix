{ config, tools, ... }:
let
  socket = "${config.home.homeDirectory}/.local/share/dev.txchen.govault/ssh-agent.sock";
in
{
  imports = tools.parent ./. ++ tools.files ./.;

  home.sessionVariables.SSH_AUTH_SOCK = socket;
  systemd.user.sessionVariables.SSH_AUTH_SOCK = socket;
}
