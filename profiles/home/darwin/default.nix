{ tools, lib, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  # Restart the agenix activation agent after a crash.
  launchd.agents.activate-agenix.config.KeepAlive.Crashed = lib.mkForce true;
}
