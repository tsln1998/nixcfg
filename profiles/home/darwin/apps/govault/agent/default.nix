{ config, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  home.sessionVariables.SSH_AUTH_SOCK = "${config.home.homeDirectory}/Library/Application Support/dev.txchen.govault/ssh-agent.sock";
}
